output "vm_list" {
  value = concat(
    [
      for i in yandex_compute_instance.web : {
        name = i.name
        id   = i.id
        fqdn = i.fqdn
      }
    ],
    [
      for k, v in yandex_compute_instance.db : {
        name = v.name
        id   = v.id
        fqdn = v.fqdn
      }
    ]
  )
}
