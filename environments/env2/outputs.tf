output "random_value" {
  description = "A new random value generated on every apply"
  value       = random_pet.this.id
}
