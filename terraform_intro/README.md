Задание 1. 
(2) personal.auto.tfvars — файл, который предназначен для хранения секретной информации. 
**/.terraform/* и .terraform* — кэш Terraform (провайдеры, метаданные), не для секретов;
*.tfstate и *.tfstate.* - файлы состояния, в которые секреты могут попадать сами по себе, но хранить в них что-то намеренно нельзя;
!.terraformrc - наоборот, файл, который не игнорируется, то есть коммитится в репозиторий.

(3) Секретное значение получившееся у меня - 9KY9jaTiSmG6pZpA. Скриншот приложил "Секретное значение.png"

(4)
1.  У docker_image нет имени ресурса. Синтаксис требует две метки - тип и имя. Исправление: resource "docker_image" "nginx"
2.  Имя ресурса не может начинаться с цифры. В docker_container.1nginx метка 1nginx невалидна - имена ресурсов начинаются с буквы или подчёркивания. Исправление: resource "docker_container" "nginx"
3.  Ссылка на несуществующий ресурс и опечатка в атрибуте. Исправление: name  = "example_${random_password.random_string.result}"

(5) 
Скриншот "запущенный контейнер через terraform.png"

(6)
Флаг auto-approve дает возможность выполнить план без подтверждения. Применения auto-approve не прощает ошибок. 
Полезен в скриптах и CI/CD, где никто не сидит в терминале и не может ввести yes.
Скриншот "контейнер с новым именем.png"

(7)
Скриншот "уничтожение созданных ресурсов.png"

(8)
Из-за keep_locally = true образ nginx:latest останется в локальном кэше Docker, с точки зрения Terraform ресурс docker_image уничтожен.
Подтверждение из документации: keep_locally (Boolean) If true, then the Docker image won't be deleted on destroy operation. If this is false, it will delete the image from the docker local storage on destroy operation.
