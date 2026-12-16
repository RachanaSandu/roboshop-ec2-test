module "ec2" {
  source        = "../terraform-aws-instance"
  sg_ids        = var.security_group_ids # here we can give custome variable names, but make sure mention variable value same as in common code variable name, you can create variable key of variable value your own here only.  
  instance_type = var.instance_type
  tags          = var.tags
}

# in common code of terraform-aws-instance we gave variable names as sg_ids, but here we mention that variable name but we created another variables.tf file at we created our own variable name as security_group_ids ,and mentioned in ec2.tf file as var.security_group_ids
# if in common code you gave values for variables, if i give values here these values will be override. it will consider values frome here in run time. 
# you can use same variable names in both variables files. 
# you can also override default variables. 
# after run the code you will get new folder as modules in .terraform folder 