resource "aws_db_subnet_group" "main" {
  name       = "incident-platform-db-subnet-group"
  subnet_ids = [aws_subnet.private_a.id, aws_subnet.private_b.id]
  tags = {
    Name = "incident-platform-db-subnet-group"
  }
}

resource "aws_db_instance" "main" {
  identifier                  = "incident-platform-db"
  db_name                     = "incidents"
  allocated_storage           = 20
  engine                      = "postgres"
  engine_version              = "18"
  instance_class              = "db.t3.micro"
  storage_type                = "gp3"
  username                    = "incident_admin"
  manage_master_user_password = true

  db_subnet_group_name = aws_db_subnet_group.main.name

  publicly_accessible    = false
  multi_az               = false
  skip_final_snapshot    = true
  vpc_security_group_ids = [aws_security_group.rds.id]

  tags = {
    Name = "incident-platform-db"
  }
}