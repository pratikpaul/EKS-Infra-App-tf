# ACM SSL Certificate for ex3.myapp-demo-93.com

# Request SSL certificate from AWS Certificate Manager
# resource "aws_acm_certificate" "ex3_cert" {
#   domain_name       = "ex3.myapp-demo-93.com"
#   validation_method = "DNS"
# 
#   tags = {
#     Name        = "ex3.myapp-demo-93.com"
#     Environment = local.env
#     ManagedBy   = "terraform"
#   }
# 
#   lifecycle {
#     create_before_destroy = true
#   }
# }
# 
# # Automatically create DNS validation records in Route53
# resource "aws_route53_record" "cert_validation" {
#   for_each = {
#     for dvo in aws_acm_certificate.ex3_cert.domain_validation_options : dvo.domain_name => {
#       name   = dvo.resource_record_name
#       record = dvo.resource_record_value
#       type   = dvo.resource_record_type
#     }
#   }
# 
#   allow_overwrite = true
#   name            = each.value.name
#   records         = [each.value.record]
#   ttl             = 60
#   type            = each.value.type
#   zone_id         = aws_route53_zone.main.zone_id
# }
# 
# # Wait for certificate validation to complete
# resource "aws_acm_certificate_validation" "ex3_cert" {
#   certificate_arn         = aws_acm_certificate.ex3_cert.arn
#   validation_record_fqdns = [for record in aws_route53_record.cert_validation : record.fqdn]
# }
# 
# # Output the certificate ARN for use in ingress
# output "acm_certificate_arn" {
#   description = "ARN of the ACM certificate for ex3.myapp-demo-93.com"
#   value       = aws_acm_certificate.ex3_cert.arn
# }
# 
# output "acm_certificate_status" {
#   description = "Status of the ACM certificate"
#   value       = aws_acm_certificate.ex3_cert.status
# }
