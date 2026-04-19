# Smart Contracts Report

This document provides a comprehensive overview of all smart contracts in the platform.

## 📊 Summary

**Total Contracts**: 10 contracts
- **Location**: All contracts in `creator-contracts/contracts/`
- **Purpose**: Creator asset management, licensing, and metadata system

---

## 🎨 Creator & Asset Contracts

### 1. **AssetRegistry.sol** (`creator-contracts/contracts/AssetRegistry.sol`)
**Type**: Asset Registry  
**Purpose**: Register and manage creator assets  
**Key Features**:
- Asset registration with unique keys
- License management
- Consignment tracking
- Premium fee system
- Creator credits system
- Integration with MediaRegistry
- UUPS upgradeable

**Main Functions**:
- `registerAsset()` - Register new asset
- `consignAsset()` - Consign asset for licensing
- `createLicense()` - Create license types
- Asset metadata management

**Dependencies**:
- MediaRegistry
- LicenseRegistry

---

### 2. **LicenseRegistry.sol** (`creator-contracts/contracts/LicenseRegistry.sol`)
**Type**: License Registry  
**Purpose**: Manage digital asset licenses  
**Key Features**:
- License type management (mintable, elastic)
- License instance tracking
- USD/VTRU exchange rate
- Integration with CreatorVault
- Platform fee system

**Main Functions**:
- `createLicenseType()` - Define license types
- `issueLicense()` - Issue licenses to users
- `mintLicense()` - Mint license NFTs
- Exchange rate management
- `setVIBEContract()` - Set VIBE contract address
- `setCollectorCreditContract()` - Set CollectorCredit contract address

**Dependencies**:
- AssetRegistry
- CreatorVaultFactory

---

### 3. **MediaRegistry.sol** (`creator-contracts/contracts/MediaRegistry.sol`)
**Type**: Media Storage Registry  
**Purpose**: Store media references for assets  
**Key Features**:
- Media type management
- Asset-to-media mapping
- Batch operations
- Editor role system
- UUPS upgradeable

**Main Functions**:
- `addMedia()` - Add media to asset
- `addMediaBatch()` - Batch add media
- `getMedia()` - Retrieve all media for asset
- `getMediaByType()` - Get specific media type

---

### 4. **CreatorVault.sol** (`creator-contracts/contracts/CreatorVault.sol`)
**Type**: ERC721 Creator Vault NFT  
**Purpose**: NFT representation of creator assets  
**Key Features**:
- ERC721Enumerable NFTs
- One vault per creator
- Asset and license tracking
- Creator credits system
- Epoch-based operations
- Integration with LicenseRegistry
- UUPS upgradeable

**Main Functions**:
- `mint()` - Mint vault NFT for asset
- `getTokenInfo()` - Get asset/license info
- Creator credit management

**Dependencies**:
- LicenseRegistry

---

### 5. **CreatorVaultFactory.sol** (`creator-contracts/contracts/CreatorVaultFactory.sol`)
**Type**: Factory Contract  
**Purpose**: Deploy CreatorVault instances  
**Key Features**:
- Beacon proxy pattern
- One vault per creator key
- Vault tracking
- LicenseRegistry integration
- Ownable

**Main Functions**:
- `createVault()` - Deploy new CreatorVault
- `getVault()` - Get vault address
- Vault listing

**Dependencies**:
- CreatorVault
- CreatorVaultBeacon
- LicenseRegistry

---

### 6. **CreatorVaultBeacon.sol** (`creator-contracts/contracts/CreatorVaultBeacon.sol`)
**Type**: Beacon Proxy  
**Purpose**: Upgradeable vault implementation  
**Key Features**:
- Beacon proxy pattern for upgrades
- Single implementation for all vaults
- Ownable

**Main Functions**:
- Upgrade management

---

## 📝 Metadata & Search Contracts

### 7. **MetadataNFT.sol** (`creator-contracts/contracts/MetadataNFT.sol`)
**Type**: ERC721 Metadata Versioning NFT  
**Purpose**: Mints NFT for each metadata version, burns old version on edit  
**Key Features**:
- ERC721Enumerable NFTs for metadata versions
- Automatic minting on metadata update
- Automatic burning of previous version
- Version history tracking
- Cross-chain compatible (works on any chain)
- UUPS upgradeable

**Main Functions**:
- `updateMetadata()` - Mint new NFT, burn old one
- `getActiveMetadata()` - Get current active token ID
- `getMetadataVersion()` - Get version info
- `getVaultMetadataHistory()` - Get all versions for a vault

**Events**:
- `MetadataMinted` - New metadata NFT minted
- `MetadataBurned` - Old metadata NFT burned

---

### 8. **MetadataRegistry.sol** (`creator-contracts/contracts/MetadataRegistry.sol`)
**Type**: Metadata Management Registry  
**Purpose**: Manages metadata editing and cross-chain indexing  
**Key Features**:
- User-editable vault metadata
- Metadata versioning via NFT minting/burning
- Cross-chain search indexing
- Metadata fields: title, description, avatar, banner, social links, bio, tags
- Integration with CreatorVault
- UUPS upgradeable

**Main Functions**:
- `updateMetadata()` - Update metadata (finds user's vault)
- `updateMetadataForVault()` - Update specific vault metadata
- `getVaultMetadata()` - Get current metadata
- `indexCrossChainMetadata()` - Index metadata from other chains
- `getMetadataTokenId()` - Get metadata NFT token ID

**Metadata Fields**:
- title, description, avatarUri, bannerUri
- website, twitter, instagram, bio
- tags (array)

---

### 9. **CrossChainSearchIndexer.sol** (`creator-contracts/contracts/CrossChainSearchIndexer.sol`)
**Type**: Cross-Chain Search Aggregator  
**Purpose**: Aggregates metadata from multiple chains for search  
**Key Features**:
- Multi-chain metadata registry support
- Cross-chain metadata indexing
- Search result aggregation
- Chain registry management
- UUPS upgradeable

**Main Functions**:
- `addChainRegistry()` - Register metadata registry for a chain
- `indexMetadata()` - Index metadata from any chain
- `getVaultMetadataAllChains()` - Get all metadata across chains
- `getVaultMetadataOnChain()` - Get metadata for specific chain

**Search Integration**:
- Returns metadata from all chains for a vault
- Enables cross-chain search functionality
- Results point to metadata NFTs on respective chains

---

## 🔗 Interface Contracts

### 10. **Interfaces.sol** (`creator-contracts/contracts/Interfaces.sol`)
**Type**: Interface Definitions  
**Purpose**: Shared interfaces for creator contracts  
**Key Interfaces**:
- `ILicenseRegistry` - License registry interface
- `ICreatorVault` - Creator vault interface
- `ICreatorVaultFactory` - Factory interface
- `ICollectorCredit` - Credit system interface
- `IMediaRegistry` - Media registry interface
- `IAssetRegistry` - Asset registry interface
- Data structures (AssetInfo, LicenseInfo, etc.)

---

## 📋 Contract Dependencies

### Inter-Contract Dependencies
1. **AssetRegistry** → MediaRegistry, LicenseRegistry
2. **LicenseRegistry** → AssetRegistry, CreatorVaultFactory
3. **CreatorVault** → LicenseRegistry
4. **CreatorVaultFactory** → CreatorVault, CreatorVaultBeacon, LicenseRegistry
5. **MetadataRegistry** → MetadataNFT, CreatorVaultFactory
6. **MetadataNFT** → (standalone, called by MetadataRegistry)
7. **CrossChainSearchIndexer** → MetadataRegistry (multiple chains)

### Core Dependencies
- **OpenZeppelin Contracts**: All contracts use OpenZeppelin libraries
  - AccessControl, Pausable, ReentrancyGuard
  - ERC721, ERC721Enumerable
  - UUPS Upgradeable Proxy pattern
  - Initializable pattern

---

## 🎯 Contract Categories

| Category | Contracts | Purpose |
|----------|-----------|---------|
| **Core Registry** | AssetRegistry, LicenseRegistry, MediaRegistry | Asset and license management |
| **Creator Vaults** | CreatorVault, CreatorVaultFactory, CreatorVaultBeacon | NFT vault system for creators |
| **Metadata System** | MetadataNFT, MetadataRegistry, CrossChainSearchIndexer | Editable metadata with versioning and cross-chain search |
| **Interfaces** | Interfaces | Shared interface definitions |

---

## ✅ Deployment Considerations

### Upgradeable Contracts
All contracts use **UUPS (Universal Upgradeable Proxy Standard)** pattern:
- Allows contract upgrades
- Requires UPGRADER_ROLE
- Initializable pattern for setup

### Access Control
- **DEFAULT_ADMIN_ROLE**: Full control
- **UPGRADER_ROLE**: Can upgrade contracts
- **GRANTER_ROLE**: Can grant tokens/NFTs
- **SERVICE_ROLE**: Service operations

### Security Features
- **Pausable**: Emergency stop mechanism
- **ReentrancyGuard**: Prevents reentrancy attacks
- **AccessControl**: Role-based permissions

### Chain Agnostic
- All contracts are EVM-compatible
- Contract addresses resolved via `contracts.json`
- RPC endpoints configurable via environment variables

---

## 📝 System Architecture

The creator asset management system follows this flow:

1. **Vault Creation**: Creator vaults are deployed via `CreatorVaultFactory`
2. **Metadata Setup**: Vault metadata is set via `MetadataRegistry` (mints MetadataNFT)
3. **Asset Registration**: Creators register assets in `AssetRegistry`
4. **Media Storage**: Media files are linked to assets via `MediaRegistry`
5. **License Creation**: License types are defined in `LicenseRegistry`
6. **Asset Minting**: Assets are minted as NFTs in `CreatorVault`
7. **License Issuance**: Licenses are issued to users via `LicenseRegistry`
8. **Metadata Updates**: Users can edit vault metadata (new MetadataNFT minted, old burned)
9. **Cross-Chain Search**: `CrossChainSearchIndexer` aggregates metadata from all chains

### Metadata Versioning Flow

1. User edits metadata → `MetadataRegistry.updateMetadata()`
2. Registry calls → `MetadataNFT.updateMetadata()`
3. New NFT minted with updated metadata
4. Old NFT burned (if exists)
5. Metadata indexed for cross-chain search
6. Search results point to metadata NFTs on respective chains

---

**Report Generated**: Complete analysis of 10 smart contracts  
**Status**: All contracts documented  
**Location**: `creator-contracts/contracts/`  
**New Features**: Metadata NFT system with cross-chain search support
