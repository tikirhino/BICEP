targetScope = 'tenant'

@description('Tenant Root Management Group ID, normally the tenant GUID.')
param rootManagementGroupId string

//@description('Prefix for management group IDs.')
//param prefix string = 'contoso'

// Existing Tenant Root Management Group
resource root 'Microsoft.Management/managementGroups@2023-04-01' existing = {
  name: rootManagementGroupId
}

// Platform
resource platform 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'platform'
  properties: {
    displayName: 'Platform'
    details: {
      parent: {
        id: root.id
      }
    }
  }
}

// Connectivity
resource connectivity 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'connectivity'
  properties: {
    displayName: 'Connectivity'
    details: {
      parent: {
        id: platform.id
      }
    }
  }
}

// Identity
resource identity 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'identity'
  properties: {
    displayName: 'Identity'
    details: {
      parent: {
        id: platform.id
      }
    }
  }
}

// Management
resource management 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'management'
  properties: {
    displayName: 'Management'
    details: {
      parent: {
        id: platform.id
      }
    }
  }
}

// Security
resource security 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'security'
  properties: {
    displayName: 'Security'
    details: {
      parent: {
        id: platform.id
      }
    }
  }
}

// Landing Zones
resource landingZones 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'landingzones'
  properties: {
    displayName: 'Landing Zones'
    details: {
      parent: {
        id: root.id
      }
    }
  }
}

// Corp
resource corp 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'corp'
  properties: {
    displayName: 'Corp'
    details: {
      parent: {
        id: landingZones.id
      }
    }
  }
}

// Online
resource online 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'online'
  properties: {
    displayName: 'Online'
    details: {
      parent: {
        id: landingZones.id
      }
    }
  }
}

// Sandbox
resource sandbox 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'sandbox'
  properties: {
    displayName: 'Sandbox'
    details: {
      parent: {
        id: root.id
      }
    }
  }
}

// Decommissioned
resource decommissioned 'Microsoft.Management/managementGroups@2023-04-01' = {
  name: 'decommissioned'
  properties: {
    displayName: 'Decommissioned'
    details: {
      parent: {
        id: root.id
      }
    }
  }
}

output platformId string = platform.id
output landingZonesId string = landingZones.id
