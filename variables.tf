variable "dev_center_dev_box_definitions" {
  description = <<EOT
Map of dev_center_dev_box_definitions, attributes below
Required:
    - dev_center_id
    - image_reference_id
    - location
    - name
    - sku_name
Optional:
    - hibernate_support_enabled
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    dev_center_id             = string
    image_reference_id        = string
    location                  = string
    name                      = string
    sku_name                  = string
    hibernate_support_enabled = optional(bool)
    tags                      = optional(map(string))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.dev_center_dev_box_definitions : (
        can(regex("^[a-zA-Z0-9][a-zA-Z0-9-_.]{2,62}$", v.name))
      )
    ])
    error_message = "must start with an alphanumeric character, may contain alphanumeric characters, dashes, underscores or periods and must be between 3 and 63 characters long"
  }
  validation {
    condition = alltrue([
      for k, v in var.dev_center_dev_box_definitions : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dev_center_dev_box_definitions : (
        length(v.sku_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.dev_center_dev_box_definitions : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 7 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

