locals {
  subnet_count = max(
    length(var.public_subnets),
    length(var.private_subnets)
  )

  azs = slice(var.azs, 0, local.subnet_count)

  common_tags = merge(
    { Name = var.name },
    var.tags
  )
}
