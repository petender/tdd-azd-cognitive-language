param location string
param languageServiceName string
param principalId string
param ipAddress string
param tags object = {}
param cognitiveServices string

// Create language Service resource
resource languageService 'Microsoft.CognitiveServices/accounts@2022-03-01' = {
  name: languageServiceName
  location: location
  kind: 'TextAnalytics'
  sku: {
    name: 'F0'
    tier: 'Free'
  }
  properties: {
    customSubDomainName: languageServiceName // Set the custom subdomain name for the language Service
    disableLocalAuth: false // for now do not support api key authentication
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

resource languageServiceUserRole 'Microsoft.Authorization/roleDefinitions@2022-04-01' existing = {
  name: 'f07febfe-79bc-46b1-8b37-790e26e6e498' // Cognitive Services language Recognizer
}

resource languageServiceRBAC 'Microsoft.Authorization/roleAssignments@2022-04-01' = {
  name: guid(principalId, languageService.id, languageServiceUserRole.id)
  properties: {
    description: 'User role assignment for language Service'
    principalId: principalId
    principalType: 'User'
    roleDefinitionId: languageServiceUserRole.id
  }
}

output languageid string = languageService.id
output endpoint string = languageService.properties.endpoint
#disable-next-line outputs-should-not-contain-secrets // Don't use this in production, it's just for testing purposes.
output apikey string = languageService.listKeys().key1
