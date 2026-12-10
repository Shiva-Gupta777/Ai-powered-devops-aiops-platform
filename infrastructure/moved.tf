moved {
  from = aws_vpc.main
  to   = module.networking.aws_vpc.main
}

moved {
  from = aws_subnet.public_1
  to   = module.networking.aws_subnet.public_1
}

moved {
  from = aws_subnet.public_2
  to   = module.networking.aws_subnet.public_2
}

moved {
  from = aws_subnet.private_1
  to   = module.networking.aws_subnet.private_1
}

moved {
  from = aws_subnet.private_2
  to   = module.networking.aws_subnet.private_2
}

moved {
  from = aws_internet_gateway.main
  to   = module.networking.aws_internet_gateway.main
}

moved {
  from = aws_route_table.public
  to   = module.networking.aws_route_table.public
}

moved {
  from = aws_route_table.private
  to   = module.networking.aws_route_table.private
}

moved {
  from = aws_route_table_association.public_1
  to   = module.networking.aws_route_table_association.public_1
}

moved {
  from = aws_route_table_association.public_2
  to   = module.networking.aws_route_table_association.public_2
}

moved {
  from = aws_route_table_association.private_1
  to   = module.networking.aws_route_table_association.private_1
}

moved {
  from = aws_route_table_association.private_2
  to   = module.networking.aws_route_table_association.private_2
}

moved {
  from = aws_security_group.alb
  to   = module.security.aws_security_group.alb
}

moved {
  from = aws_security_group.app
  to   = module.security.aws_security_group.app
}

moved {
  from = aws_security_group.postgres
  to   = module.security.aws_security_group.postgres
}

moved {
  from = aws_security_group.redis
  to   = module.security.aws_security_group.redis
}