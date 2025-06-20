1. idi u system  dozni-state-buucket namesti da radi applyuj  zaitm dodaj provider.tf kad aapplyujes i oploaduj state (kada uraids init uradice sam) ako vec imas state bucket koj korsitis preskoci ovo samo referenciraj taj state bucket

2. narpavi ansible bucket. (i naravno remote state ide u s3 iz koraka 1 znaci moras provider.tf blok da imas)
primer provider.tfa

terraform {
  backend "s3" {
    bucket                      = "${STATE_BUCKET}"
    key                         = "terraform/environment/nekaputanjtvojprojekat/ime_predzadnjeg_fodlera_npr_project/ime_predzadnjeg_fodlera_npr_project.tfstate"
    region                      = "${STATE_BUCKET_REGION}"
    skip_metadata_api_check     = true
    skip_region_validation      = true
    skip_credentials_validation = true
  }
}
provider "aws" {
  region     = var.region
  profile    = var.profile
}
variable "region" {
  type    = string
  default = "${REGION}"
}
variable "profile" {
  type    = string
  default = "default"
}
variable "shared_credentials_file" {
  type    = string
  default = "~/.aws/credentials"
}
variable "s3_backend_bucket_name" {
  type    = string
  default = "${STATE_BUCKET}"
}

3. napravi jedan ECR na isti fazon kao i s3 bucket stose ovde pravi sam onadji na terraform docu pravljenej ecra-a

4. u enviroment/lab/project
dodaj variable koje fale proveri  da li variable postoje zparaov  za  svaku stvar koja je referencirana
u variable.tf samo definises variable

u terraform.tfvars im dajes zapravo rpavu vrednost.

obavi to pa posle pripremamo ostalo