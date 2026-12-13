Задание 1. Ошибки в main.tf:

platform_id = "standart-v4" — во-первых, опечатка, правильно standard. Во-вторых, платформы standard-v4 в Yandex Cloud не существует, есть standard-v1 (Intel Broadwell), standard-v2 (Cascade Lake), standard-v3 (Ice Lake) и standard-v4a (AMD Zen 4). Ошибка: Ошибка: Ошибка при запросе API для создания экземпляра: x-request-id = 8902e8b6-b6b8-46d2-b7dd-712f9a871a17 x-server-trace-id = b06e41989d2fd7aa:775d58ed1c6a84de:4e8e1dfe7d3a6f82: 1 x-client-trace-id = 0ecf1f00-703b-492b-957a- 6af145182574 ошибка rpc: code = FailedPrecondition desc = Платформа "standart-v4" не найдена

core_fraction = 5 несовместимо с современными платформами. Уровень производительности vCPU в 5% доступен только на старых платформах standard-v1 и standard-v2. На standard-v3 минимальный уровень — 20%. Так что нельзя одновременно выбрать standard-v4/4a и 5% — план упадет. Ошибка: Ошибка: Ошибка при запросе API для создания экземпляра: x-request-id = e9471fb7-b3ca-43d0-be7f-9c42f58f596e x-server-trace-id = a4af5c392ded8d2e: ce001bab9ce70865:4a9ff61dc97d335d: 1 x-client-trace-id = 088785b3-e53a-463f-a42b- ошибка rpc 715148ae4490: code = InvalidArgument desc = указанная доля ядра недоступна на платформе "standard-v3"; допустимые доли ядра: 20, 50, 100

cores = 1 < минимума. На Ice Lake (standard-v3) минимальное количество виртуальных ЦП — 2, количество ядер — чётное. Ошибка: Ошибка: Ошибка при запросе API для создания экземпляра: x-request-id = f083c3bd-5bec-4af1-8813-ef6efbb2eaf6 x-server-trace-id = 1d80f71a76ce4046:877412997654a21a:5c0f1f8ae5fc4489:1 x-client-trace-id = f7db9af7-c458-4358-a2b5- ошибка rpc 7f482e9f0789: code = InvalidArgument desc = указанное количество ядер недоступно на платформе "standard-v3"; допустимое количество ядер: 2, 4

"curl в созданной через терраформ ВМ.png" — скриншот с командой curl ifconfig.me

preemptible = true — прерываемая ВМ. Параметр позволяет платформе Яндекс.Облако выключать ВМ при простое. Прерываемая ВМ стоит примерно в 2–3 раза дешевле обычной. Даже если никто не забирает ресурсы, прерываемая ВМ живет максимум 24 часа, после чего ее принудительно выключают.

core_fraction = 20 — «неполная мощность» ядра. Это уровень гарантированной производительности одного виртуального ЦП в процентах. Машине гарантируется только 20 % времени работы ЦП. Остальные 80% она делит с другими машинами на том же физическом сервере.

"Созданная ВМ в веб-интерфейсе Yandex Cloud.png" — скриншот ЛК Yandex Cloud с созданной ВМ, на котором виден внешний ip-адрес.

Задание 2. "план после избавления от хардкодинга.png" — скриншот проверки terraform plan после создания переменных.

Задание 3. Файл vms_platform.tf содержит переменные для создания обеих ВМ. Находится в репозитории. Строки для этого задания закомментированы. 

Задание 4. "apply после изменений.png" - скриншот, где видны Outputs. Файл outputs.tf в репозитории.

Задание 5. Файл locals.tf описан. Интерполяция используется для назначения имен ВМ. Файл в репозитории. 

Задание 6. Заменил 8 отдельных блоков на одну map переменную. Итоговая переменная в vms_platform.tf. 

Задание 7. В файле console.tf объявлен блок locals, поэтому необходимо использовать префикс local.
(1)> local.test_list[1]
"staging"
(2)> length(local.test_list)
3
(3)> local.test_map.admin
"John"
> keys(local.test_map)
[
  "admin",
  "user",
]
(4)> "${local.test_map.admin} is admin for production server based on OS ${local.servers.production.image} with ${local.servers.production.cpu} vcpu, ${local.servers.production.ram} ram and ${length(local.servers.production.disks)} virtual disks"
"John is admin for production server based on OS ubuntu-20-04 with 10 vcpu, 40 ram and 4 virtual disks"

Задание 8. Добавил текст в файл terraform.tfvars. Выражение для отображения "ssh -o 'StrictHostKeyChecking=no' ниже

terraform console
> var.test[0]["dev1"][0]
"ssh -o 'StrictHostKeyChecking=no' ubuntu@62.84.124.117"
