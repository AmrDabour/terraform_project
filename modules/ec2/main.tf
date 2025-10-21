# Create Key Pair from public key
resource "aws_key_pair" "main" {
  key_name   = var.key_name
  public_key = file("${path.root}/terrform_project.pub")

  tags = {
    Name = var.project_name
  }
}

# EC2 Instances - Public Subnets
resource "aws_instance" "public_1" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.public_subnet_1_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = aws_key_pair.main.key_name
  user_data              = file("${path.root}/nginx.sh")

  tags = {
    Name = "${var.project_name}-public-1"
  }
}

resource "aws_instance" "public_2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.public_subnet_2_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = aws_key_pair.main.key_name
  user_data              = file("${path.root}/nginx.sh")

  tags = {
    Name = "${var.project_name}-public-2"
  }
}

# EC2 Instances - Private Subnets
resource "aws_instance" "private_1" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet_1_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = aws_key_pair.main.key_name

  tags = {
    Name = "${var.project_name}-private-1"
  }
}

resource "aws_instance" "private_2" {
  ami                    = var.ami_id
  instance_type          = var.instance_type
  subnet_id              = var.private_subnet_2_id
  vpc_security_group_ids = [var.security_group_id]
  key_name               = aws_key_pair.main.key_name

  tags = {
    Name = "${var.project_name}-private-2"
  }
}