resource "aws_instance" "admin" {
  ami           = data.aws_ami.ubuntu.id
  instance_type = var.instance_type
  instance_market_options {
    market_type = "spot"

    spot_options {
      spot_instance_type             = "persistent"
      instance_interruption_behavior = "stop"
    }
  }
}