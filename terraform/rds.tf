resource "aws_db_subnet_group" "main" {
  name       = "${var.project}-db-subnet-group"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
  tags = {
    Name = "${var.project}-db-subnet-group"
  }
}

resource "aws_db_instance" "main" {
  identifier                  = "${var.project}-db"
  db_name                     = "incidents"
  allocated_storage           = 20
  engine                      = "postgres"
  engine_version              = var.db_engine_version
  instance_class              = var.db_instance_class
  storage_type                = "gp3"
  username                    = "incident_admin"
  manage_master_user_password = true

  db_subnet_group_name = aws_db_subnet_group.main.name

  publicly_accessible    = false
  multi_az               = false
  skip_final_snapshot    = true
  vpc_security_group_ids = [aws_security_group.rds.id]

  tags = {
    Name = "${var.project}-db"
  }
}