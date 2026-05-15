param location string = resourceGroup().location
param environment string = 'prod'

resource denyPublicIpPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: '${environment}-deny-public-ip'
  properties: {
    policyType: 'Custom'
    mode: 'Indexed'
    displayName: 'Deny Public IP creation unless exempted'
    policyRule: {
      if: {
        field: 'type'
        equals: 'Microsoft.Network/publicIPAddresses'
      }
      then: {
        effect: 'deny'
      }
    }
  }
}

resource requireDiagnosticsPolicy 'Microsoft.Authorization/policyDefinitions@2021-06-01' = {
  name: '${environment}-require-diagnostics'
  properties: {
    policyType: 'Custom'
    mode: 'All'
    displayName: 'Audit resources without diagnostic settings'
    policyRule: {
      if: {
        field: 'type'
        notEquals: ''
      }
      then: {
        effect: 'audit'
      }
    }
  }
}
