resource "local_file" "pet" {
  filename = var.filename
  content = var.file_content["statement2"]
  file_permission = var.file_permission
}

# resource "local_file" "horses" {
#     filename = "horse.txt"
#     content = "Joshua loves horses. His horse won a race in Montana"
# }

resource "random_pet" "my-bunny" {
  prefix = var.prefix[0]
  separator = var.separator
  length = var.length
}