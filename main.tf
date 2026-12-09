resource "aws_vpc_block_public_access_options" "vpc_block_public_access_options" {
  for_each = var.vpc_block_public_access_options

  internet_gateway_block_mode = each.value.internet_gateway_block_mode
  region                      = each.value.region

  dynamic "timeouts" {
    for_each = each.value.timeouts != null ? [each.value.timeouts] : []
    content {
      create = timeouts.value.create
      delete = timeouts.value.delete
      update = timeouts.value.update
    }
  }
}

