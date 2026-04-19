# Metadata NFT System Documentation

## Overview

The Metadata NFT System enables fully editable creator vault metadata with versioning through NFT minting/burning. Each metadata edit creates a new NFT and burns the previous version, maintaining a complete history while keeping only the current version active.

## Architecture

### Core Contracts

1. **MetadataNFT.sol** - ERC721 contract that mints/burns metadata NFTs
2. **MetadataRegistry.sol** - Manages metadata updates and cross-chain indexing
3. **CrossChainSearchIndexer.sol** - Aggregates metadata from all chains for search

### Key Features

- **Versioning**: Each edit mints a new NFT, burns the old one
- **Cross-Chain**: Metadata works on any chain, searchable across all chains
- **Search Integration**: Direct search results point to metadata NFTs
- **Immutable History**: All versions are tracked (even burned NFTs have history)

## Contract Details

### MetadataNFT.sol

**Purpose**: ERC721 contract for metadata versioning

**Key Functions**:
- `updateMetadata(vault, metadataUri)` - Mints new NFT, burns old one
- `getActiveMetadata(vault)` - Get current active token ID
- `getMetadataVersion(tokenId)` - Get version info
- `getVaultMetadataHistory(vault)` - Get all versions for a vault

**Events**:
- `MetadataMinted` - New metadata NFT minted
- `MetadataBurned` - Old metadata NFT burned

### MetadataRegistry.sol

**Purpose**: Manages metadata updates and editing

**Key Functions**:
- `updateMetadata(...)` - Update metadata (finds user's vault)
- `updateMetadataForVault(vault, ...)` - Update specific vault metadata
- `getVaultMetadata(vault)` - Get current metadata
- `indexCrossChainMetadata(...)` - Index metadata from other chains

**Metadata Fields**:
- title, description, avatarUri, bannerUri
- website, twitter, instagram, bio
- tags (array)

### CrossChainSearchIndexer.sol

**Purpose**: Cross-chain metadata aggregation for search

**Key Functions**:
- `addChainRegistry(chainId, registry)` - Register metadata registry for a chain
- `indexMetadata(...)` - Index metadata from any chain
- `getVaultMetadataAllChains(vault)` - Get all metadata across chains
- `getVaultMetadataOnChain(vault, chainId)` - Get metadata for specific chain

## Workflow

### 1. Initial Metadata Creation

```
User → MetadataRegistry.updateMetadata(...)
  → MetadataNFT.updateMetadata(vault, metadataUri)
  → Mint NFT #1
  → Store in MetadataRegistry
  → Index for cross-chain search
```

### 2. Metadata Edit

```
User → MetadataRegistry.updateMetadata(...)
  → MetadataNFT.updateMetadata(vault, newMetadataUri)
  → Mint NFT #2
  → Burn NFT #1
  → Update MetadataRegistry
  → Re-index for cross-chain search
```

### 3. Cross-Chain Search

```
Search Query
  → CrossChainSearchIndexer.getVaultMetadataAllChains(vault)
  → Returns metadata from all chains
  → Results point to metadata NFTs on respective chains
```

## Integration with CreatorVault

The metadata system is independent but integrates with CreatorVault:

1. **Vault Address**: Metadata is keyed by CreatorVault address
2. **Ownership**: Only vault wallets can update metadata
3. **Search**: Search results include vault address and chain ID

## Cross-Chain Search Implementation

### On-Chain Indexing

Each chain has its own MetadataRegistry that:
- Stores local metadata
- Emits events for cross-chain indexing
- Can be queried by indexer

### Off-Chain Indexer Service

A backend service (worker) should:
1. Listen to `MetadataUpdated` events on all chains
2. Call `CrossChainSearchIndexer.indexMetadata()` on the indexer contract
3. Maintain search database with metadata from all chains

### Search Query Flow

```
User Search
  → Backend queries CrossChainSearchIndexer
  → Gets metadata from all chains
  → Returns results with:
     - Vault address
     - Chain ID
     - Token ID (metadata NFT)
     - Metadata URI
```

## Deployment

### Deployment Order

1. Deploy `MetadataNFT` on each target chain
2. Deploy `MetadataRegistry` on each chain (pointing to local MetadataNFT)
3. Deploy `CrossChainSearchIndexer` on main chain (or all chains)
4. Register each chain's MetadataRegistry with CrossChainSearchIndexer

### Configuration

```solidity
// On each chain
MetadataNFT metadataNFT = new MetadataNFT();
MetadataRegistry registry = new MetadataRegistry(metadataNFT, vaultFactory);
metadataNFT.setMetadataRegistry(registry);

// On indexer chain
CrossChainSearchIndexer indexer = new CrossChainSearchIndexer();
indexer.addChainRegistry(1, registryEthereum);  // Ethereum
indexer.addChainRegistry(137, registryPolygon); // Polygon
// ... etc for all chains
```

## Usage Examples

### Update Metadata

```solidity
// User calls with their vault address
metadataRegistry.updateMetadataForVault(
    vaultAddress,
    "My Creator Name",
    "Description of my work",
    "ipfs://...avatar",
    "ipfs://...banner",
    "https://mywebsite.com",
    "@myhandle",
    "@myhandle",
    "Bio text here",
    ["tag1", "tag2", "tag3"]
);
```

### Query Metadata

```solidity
// Get current metadata
VaultMetadata memory metadata = metadataRegistry.getVaultMetadata(vault);

// Get metadata NFT token ID
uint256 tokenId = metadataRegistry.getMetadataTokenId(vault);

// Get metadata from MetadataNFT
MetadataVersion memory version = metadataNFT.getMetadataVersion(tokenId);
```

### Cross-Chain Search

```solidity
// Get all metadata for a vault across chains
SearchResult[] memory results = indexer.getVaultMetadataAllChains(vault);

// Get metadata for specific chain
SearchResult memory result = indexer.getVaultMetadataOnChain(vault, 137);
```

## Search Integration

### Backend API Endpoint

The search API should query the CrossChainSearchIndexer:

```typescript
// Pseudo-code
async function searchMetadata(query: string) {
  // Query indexer for all matching vaults
  const results = await indexerContract.getVaultMetadataAllChains(vault);
  
  // Filter by search query (title, description, tags)
  const filtered = results.filter(r => 
    r.metadataUri.includes(query) // In production, parse JSON
  );
  
  // Return with chain info
  return filtered.map(r => ({
    vault: r.vault,
    chainId: r.chainId,
    tokenId: r.tokenId,
    metadataUri: r.metadataUri,
    // Parse metadata JSON for display
  }));
}
```

### Frontend Integration

Search results should link to:
- Metadata NFT on the respective chain
- Format: `https://explorer.chain.com/address/{MetadataNFT}/token/{tokenId}`
- Or custom viewer: `/metadata/{chainId}/{vault}/{tokenId}`

## Security Considerations

1. **Access Control**: Only vault wallets can update metadata
2. **Validation**: Validate metadata URIs and content
3. **Rate Limiting**: Prevent spam updates
4. **Gas Optimization**: Batch updates if needed

## Future Enhancements

1. **IPFS Integration**: Auto-upload metadata to IPFS
2. **Metadata Validation**: Schema validation for metadata JSON
3. **Search Optimization**: Full-text search indexing
4. **Multi-Vault Support**: Users with multiple vaults
5. **Metadata Templates**: Pre-defined metadata structures

## Testing

Test scenarios:
1. Mint initial metadata NFT
2. Edit metadata (mint new, burn old)
3. Query metadata across chains
4. Search functionality
5. Access control (only vault wallets)

---

**Status**: Contracts created, ready for testing and deployment
**Next Steps**: 
1. Fix base64 encoding in MetadataRegistry
2. Add vault lookup in MetadataRegistry
3. Create backend indexer service
4. Update search API to query metadata NFTs


