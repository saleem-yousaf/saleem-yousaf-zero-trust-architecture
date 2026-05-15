@description('Deployment location')
param location string = resourceGroup().location

@description('Environment name')
param environment string = 'prod'

@description('Hub VNet CIDR')
param hubAddressPrefix string = '10.40.0.0/16'

@description('Application VNet CIDR')
param appAddressPrefix string = '10.50.0.0/16'

resource hubVnet 'Microsoft.Network/virtualNetworks@2023-09-01' = {
  name: '${environment}-hub-vnet'
  location: location
  properties: {
    addressSpace: { addressPrefixes: [hubAddressPrefix] }
    subnets: [
      { name: 'AzureFirewallSubnet'; properties: { addressPrefix: '10.40.1.0/24' } }
      { name: 'snet-inspection'; properties: { addressPrefix: '10.40.10.0/24' } }
      { name: 'snet-management'; properties: { addressPrefix: '10.40.20.0/24' } }
    ]
  }
}

resource appVnet 'Microsoft.Network/virtualNetworks@2023-09-01' = {
  name: '${environment}-app-vnet'
  location: location
  properties: {
    addressSpace: { addressPrefixes: [appAddressPrefix] }
    subnets: [
      { name: 'snet-app'; properties: { addressPrefix: '10.50.10.0/24'; networkSecurityGroup: { id: appNsg.id } } }
      { name: 'snet-data'; properties: { addressPrefix: '10.50.20.0/24'; networkSecurityGroup: { id: dataNsg.id } } }
      { name: 'snet-private-endpoints'; properties: { addressPrefix: '10.50.30.0/24' } }
    ]
  }
}

resource appNsg 'Microsoft.Network/networkSecurityGroups@2023-09-01' = {
  name: '${environment}-app-nsg'
  location: location
  properties: {
    securityRules: [
      {
        name: 'allow-https-from-ingress'
        properties: {
          priority: 100
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '443'
          sourceAddressPrefix: '10.40.10.0/24'
          destinationAddressPrefix: '10.50.10.0/24'
        }
      }
      {
        name: 'deny-all-inbound'
        properties: {
          priority: 4096
          direction: 'Inbound'
          access: 'Deny'
          protocol: '*'
          sourcePortRange: '*'
          destinationPortRange: '*'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
        }
      }
    ]
  }
}

resource dataNsg 'Microsoft.Network/networkSecurityGroups@2023-09-01' = {
  name: '${environment}-data-nsg'
  location: location
  properties: {
    securityRules: [
      {
        name: 'allow-db-from-app'
        properties: {
          priority: 100
          direction: 'Inbound'
          access: 'Allow'
          protocol: 'Tcp'
          sourcePortRange: '*'
          destinationPortRange: '5432'
          sourceAddressPrefix: '10.50.10.0/24'
          destinationAddressPrefix: '10.50.20.0/24'
        }
      }
      {
        name: 'deny-all-inbound'
        properties: {
          priority: 4096
          direction: 'Inbound'
          access: 'Deny'
          protocol: '*'
          sourcePortRange: '*'
          destinationPortRange: '*'
          sourceAddressPrefix: '*'
          destinationAddressPrefix: '*'
        }
      }
    ]
  }
}
