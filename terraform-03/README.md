Задание 1. 
"Задание 1. Группы безопасности.png" - скриншот с группами безопасности

Задание 2.
"Задание 2. Создание ВМ web и db.png" - скриншот с выполненным созданием ВМ через terraform. Код с параметрами ВМ в репозитории. 
Уточнение: name = "web-${count.index + 1}" - count.index по умолчанию начинается с 0. Если написать "web-${count.index}", получатся web-0 и web-1. Для соответствия именам «web-1 и web-2» нужно добавить 1
Уточнение: Группа безопасности указывается в блоке network_interface с помощью security_group_ids
Уточнение: allow_stopping_for_update = true - параметр, который позволяет через terraform остановить ВМ. У моего провайдера есть проблемы с подключением до определенных ip адресов yandex. Чтобы успешно подключиться по ssh, мне нужно было нахначить другой публичный ip адрес на ВМ. Для этого нужно было останавливать машину.

Задание 3.
Файл с кодом создания дисков и ВМ с подключенными дисками в репозитории с именем disk_vm.tf. 
resource "yandex_compute_disk" "data_disks" - создание 3-ех дисков через count

Задание 4. 
"Задание 4. Применения ansible через terraform, но с не удачным подключением к ВМ replica.png" - скриншот применения terraform apply с настроенным ansible. Как говорил выше, есть проблемы с подключением к определенным ip адресам ВМ. Не удалось подключиться к ВМ replica и выполнить команды, описанные в playbook.
В playbook (test.yml) оставил только задачу по подключению ко всем ВМ и установку nginx. 
В ansible.tf описан механизм запуска ansible через terraform. 
Роль переменной web_provision
variable "web_provision" {
  type    = bool
  default = true
}
Это булев переключатель. 

Задание 5.
"Задание 5. Вывод output.png" - скриншот с выводом output.
Файл outputs.tf в репозитории.

Задание 6. 
В ansible.tf null_resource заменен на terraform_data 
В terraform_data.web_hosts_provision:
count = var.web_provision == true ? 1 : 0
Когда web_provision = true: count = 1, ресурс terraform_data создаётся, provisioner выполняется.
Когда web_provision = false: count = 0, ресурс не создаётся, Ansible не запускается.

Также local-exec используется в ansible.tf внутри terraform_data.web_hosts_provision. 
local-exec — это один из типов provisioner-ов Terraform. Он указывается внутри ресурса и выполняет shell-команду локально. В моем коде есть два блока с local-exec, которые добавляет ssh ключ в ssh-agent и запускают ansible.

Задание 7. 
Чтобы удалить третий элемент из вывода можн использовать выражение for + индекс
Удалить нужно третий элемент (индекс 2, так как индексация начинается с 0) из обоих списков внутри объекта.
{
  network_id   = local.vpc.network_id
  subnet_ids   = [for i, v in local.vpc.subnet_ids : v if i != 2]
  subnet_zones = [for i, v in local.vpc.subnet_zones : v if i != 2]
}

Задание 8.
Ошибка - лишний пробел в имени атрибута platform_id, а также пропущена закрывающая фигурная скобка } в интерполяции.
${i["network_interface"][0]["nat_ip_address"] - не закрыта }. Должно быть ${i["network_interface"][0]["nat_ip_address"]}. Из-за этого Terraform не может определить конец интерполяции и сообщает об ошибке на этой строке.
i["platform_id "] - в имени атрибута лишний пробел: "platform_id " вместо "platform_id". Даже если синтаксис исправить, Terraform не найдёт такой атрибут у объекта ВМ.

Исправленный шаблон:
[webservers]
%{~ for i in webservers ~}
${i["name"]} ansible_host=${i["network_interface"][0]["nat_ip_address"]} platform_id=${i["platform_id"]}
%{~ endfor ~}


Задание 9.
[for i in range(1, 100) : format("rc%02d", i}]
for i in range(1, 100) - генерирует число от 1 до 99 (100 не включается) 
format("rc%02d", i} - функция формирует строки rc0 

[for i in range(1. 100) : format("rc%02d", i) if !( i % 10 == 7 || i % 10 == 8 || i % 10 == 9 || i % 10 == 0) || i == 19]
i % 10 == 7 || i % 10 == 8 || i % 10 == 9 || i % 10 == 0 - условие пропуска чисел. заканчивающихся на 7, 8, 9, 0
|| i == 19 - условие при котором строка rc19 формируется
