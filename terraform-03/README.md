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
