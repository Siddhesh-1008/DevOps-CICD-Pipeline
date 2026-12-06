resource "aws_security_group" "jenkins_sg" {
  name = "jenkins-sg"
  ingress {
    from_port = 22
    to_port = 22
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 8080
    to_port = 8080
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  ingress {
    from_port = 80
    to_port = 80
    protocol = "tcp"
    cidr_blocks = ["0.0.0.0/0"]
  }
  egress {
    from_port = 0
    to_port = 0
    protocol = "-1"
    cidr_blocks = ["0.0.0.0/0"]
  }
}
resource "aws_instance" "jenkins" {
  ami = "ami-0f58b397bc5c1f2e8"
  instance_type = "t3.micro"
  key_name = "jenkins-key"
  vpc_security_group_ids = [aws_security_group.jenkins_sg.id]
  tags = { Name = "jenkins-server" }
}
