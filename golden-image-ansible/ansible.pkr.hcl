packer {
  required_plugins {
    amazon = {
      version = ">= 1.2.8"
      source  = "github.com/hashicorp/amazon"
    }
  }
}

source "amazon-ebs" "ansible" {
  ami_name      = "golden-image-ansible"
  instance_type = "t2.micro"
  region        = "us-east-1"
  source_ami    = "ami-09c813fb71547fc4f"
  ssh_username  = "ec2-user"
  ssh_password  = "DevOps321"
}

build {
  name    = "golden-image"
  sources = ["source.amazon-ebs.ansible"]
   provisioner "shell" {
    inline = [
      "sudo pip3.11 install ansible hvac"
    ]
  }
}

# to build the image we go to the image location that is ansible.pkr.hch and run the following commands
# packer init .
# packer validate .
# packer build ansible.pkr.hcl