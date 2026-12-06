locals {
  name_prefix         = "${var.kortnavn}-${var.project}"
  resource_group_name = "${local.name_prefix}-rg"
}