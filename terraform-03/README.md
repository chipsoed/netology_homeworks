Задание 7. 
Чтобы удалить третий элемент из вывода можн использовать выражение for + индекс
Удалить нужно третий элемент (индекс 2, так как индексация начинается с 0) из обоих списков внутри объекта.
{
  network_id   = local.vpc.network_id
  subnet_ids   = [for i, v in local.vpc.subnet_ids : v if i != 2]
  subnet_zones = [for i, v in local.vpc.subnet_zones : v if i != 2]
}
