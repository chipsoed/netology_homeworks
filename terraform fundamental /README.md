Задание 1.
Ошибки в main.tf:
1. platform_id = "standart-v4" - во-первых опечатка, правильно standard. Во-вторых, платформы standard-v4 в Yandex Cloud не существует, есть standard-v1 (Intel Broadwell), standard-v2 (Cascade Lake), standard-v3 (Ice Lake) и standard-v4a (AMD Zen 4).
Ошибка: Error: Error while requesting API to create instance: x-request-id = 8902e8b6-b6b8-46d2-b7dd-712f9a871a17 x-server-trace-id = b06e41989d2fd7aa:775d58ed1c6a84de:4e8e1dfe7d3a6f82:1 x-client-trace-id = 0ecf1f00-703b-492b-957a-6af145182574 rpc error: code = FailedPrecondition desc = Platform "standart-v4" not found

3. core_fraction = 5 не совместим с современными платформами. Уровень производительности vCPU в 5% доступен только на старых платформах standard-v1 и standard-v2. На standard-v3 минимальный — 20%. Так что нельзя одновременно выбрать standard-v4/4a и 5% - план упадёт.
Ошибка: Error: Error while requesting API to create instance: x-request-id = e9471fb7-b3ca-43d0-be7f-9c42f58f596e x-server-trace-id = a4af5c392ded8d2e:ce001bab9ce70865:4a9ff61dc97d335d:1 x-client-trace-id = 088785b3-e53a-463f-a42b-715148ae4490 rpc error: code = InvalidArgument desc = the specified core fraction is not available on platform "standard-v3"; allowed core fractions: 20, 50, 100

3. cores = 1 < минимума. На Ice Lake (standard-v3) минимальное число vCPU — 2, чётное количество ядер.
Ошибка: Error: Error while requesting API to create instance: x-request-id = f083c3bd-5bec-4af1-8813-ef6efbb2eaf6 x-server-trace-id = 1d80f71a76ce4046:877412997654a21a:5c0f1f8ae5fc4489:1 x-client-trace-id = f7db9af7-c458-4358-a2b5-7f482e9f0789 rpc error: code = InvalidArgument desc = the specified number of cores is not available on platform "standard-v3"; allowed core number: 2, 4

"curl в созданной через терраформ ВМ.png" - Скриншот с командой curl ifconfig.me 

preemptible = true - прерываемая ВМ. Параметр позволяет платформе yandex cloud выключить ВМ при простое. Прерываемые ВМ стоят примерно в 2–3 раза дешевле обычных. Даже если никто не забирает ресурсы, прерываемая ВМ живёт максимум 24 часа, потом её принудительно выключают.

core_fraction = 20 — «неполная мощность» ядра. Это уровень гарантированной производительности одного vCPU в процентах. Машине гарантируют только 20% времени CPU. Остальные 80% она делит с другими машинами на том же физическом сервере.

"Созданная ВМ в веб интерфейсе Yandex Cloud.png" - скриншот ЛК Yandex Cloud с созданной ВМ, где видно внешний ip-адрес.

Задание 2.
"план после избавления от хардкодинга.png" - скриншот проверки terraform plan после создания переменных. 

Задание 3.
Файл vms_platform.tf содержит в себе переменные для создания обеих ВМ. Лежит в репозитории.
