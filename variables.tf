variable "application_insights_workbook_templates" {
  description = <<EOT
Map of application_insights_workbook_templates, attributes below
Required:
    - location
    - name
    - resource_group_name
    - template_data
    - galleries (block):
        - category (required)
        - name (required)
        - order (optional)
        - resource_type (optional)
        - type (optional)
Optional:
    - author
    - localized
    - priority
    - tags
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    location            = string
    name                = string
    resource_group_name = string
    template_data       = string
    author              = optional(string)
    localized           = optional(string)
    priority            = optional(number)
    tags                = optional(map(string))
    galleries = list(object({
      category      = string
      name          = string
      order         = optional(number)
      resource_type = optional(string)
      type          = optional(string)
    }))
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        length(v.galleries) >= 1
      )
    ])
    error_message = "Each galleries list must contain at least 1 items"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        can(jsondecode(v.template_data))
      )
    ])
    error_message = "must be valid JSON"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        alltrue([for item in v.galleries : (length(item.name) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        alltrue([for item in v.galleries : (length(item.category) > 0)])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        alltrue([for item in v.galleries : (item.resource_type == null || (length(item.resource_type) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        alltrue([for item in v.galleries : (item.type == null || (length(item.type) > 0))])
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        v.author == null || (length(v.author) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        v.localized == null || (length(v.localized) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.application_insights_workbook_templates : (
        v.tags == null || (length(v.tags) <= 50)
      )
    ])
    error_message = "[from tags.Validate: invalid when len(value) > 50]"
  }
  # Note: 3 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

