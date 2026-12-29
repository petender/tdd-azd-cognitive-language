param location string
param visionServiceName string
param principalId string
param ipAddress string
param tags object = {}
param cognitiveServices string

// Create vision Service resource
resource visionService 'Microsoft.CognitiveServices/accounts@2024-10-01' = {
  name: visionServiceName
  location: location
  kind: 'ComputerVision'
  sku: {
    name: 'F0'
    }
  properties: {
    customSubDomainName: visionServiceName // Set the custom subdomain name for the vision Service
    disableLocalAuth: true
    publicNetworkAccess: (ipAddress != '') ? 'Enabled' : 'Disabled'
    networkAcls: (ipAddress != '') ? {
      defaultAction: 'Deny'
      ipRules: [
          {value: ipAddress}
      ]
      virtualNetworkRules: [
        {
          id: subnet.id
          ignoreMissingVnetServiceEndpoint: false
        }
      ]
    } : null
  }
  tags: tags
//dependsOn: [
//  subnet
//]
}
resource vnet 'Microsoft.Network/virtualNetworks@2020-06-01' existing = {
  name: '${cognitiveServices}vnet'
  
}

resource subnet 'Microsoft.Network/virtualNetworks/subnets@2020-06-01' existing = {
  parent: vnet
  name: '${cognitiveServices}sn'
}

resource visionServiceUserRole 'Microsoft.Authorization/roleDefinitions@2022-04-01' existing = {
  name: 'a97b65f3-24c7-4388-baec-2e87135dc908' // Cognitive Services User
}

resource visionServiceRBAC 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  scope: visionService
  name: guid(principalId, visionService.id, visionServiceUserRole.id)
  properties: {
    description: 'User role assignment for vision Service'
    principalId: principalId
    principalType: 'User'
    roleDefinitionId: visionServiceUserRole.id
  }
}

output visionid string = visionService.id
output endpoint string = visionService.properties.endpoint
