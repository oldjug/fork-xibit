# Metadata System Implementation Guide

This guide explains how to implement the complete metadata NFT system with backend indexer, search API updates, and frontend editing.

## 📋 Overview

The system consists of:
1. **Backend Indexer** - Listens to blockchain events and indexes metadata
2. **Search API Updates** - Queries metadata NFTs across chains
3. **Frontend Editing** - Allows users to edit vault metadata

---

## 🔧 Backend Indexer Service

### Setup

1. **Install Dependencies**
```bash
cd studio-worker
npm install ethers@^6.9.0
```

2. **Environment Variables**
Add to `.env`:
```env
# Chain RPC URLs
ETH_RPC_URL=https://eth-mainnet.g.alchemy.com/v2/YOUR_KEY
POLYGON_RPC_URL=https://polygon-mainnet.g.alchemy.com/v2/YOUR_KEY

# Contract Addresses (per chain)
ETH_METADATA_REGISTRY=0x...
ETH_METADATA_NFT=0x...
POLYGON_METADATA_REGISTRY=0x...
POLYGON_METADATA_NFT=0x...

# Search Indexer (can be on any chain)
SEARCH_INDEXER_ADDRESS=0x...
INDEXER_CHAIN_ID=1

# Start blocks for backfilling
ETH_START_BLOCK=18000000
POLYGON_START_BLOCK=50000000

# RabbitMQ
RABBITMQ_EXCHANGE_METADATA=metadata.indexer
```

3. **Start Worker**
```bash
npm run dev metadataIndexer
# Or for all workers:
npm run dev
```

### How It Works

- Listens to `MetadataUpdated` and `MetadataMinted` events on all configured chains
- Indexes metadata in `CrossChainSearchIndexer` contract
- Publishes events to RabbitMQ for further processing
- Supports backfilling historical events

---

## 🔍 Search API Updates

### Integration Points

The search system now includes metadata results. Update your backend API to:

1. **Query CrossChainSearchIndexer**
```typescript
// Example backend endpoint
app.post('/api/metadata/search', async (req, res) => {
  const { query, vault, chainId } = req.body;
  
  // Query indexer contract
  const results = await searchMetadata({
    query,
    vault,
    chainId,
  }, indexerAddress, indexerChainId);
  
  res.json({ results });
});
```

2. **Combine with Asset Search**
```typescript
// In your asset search endpoint
app.post('/assets/public/search', async (req, res) => {
  const { query, ...otherParams } = req.body;
  
  // Get asset results
  const assetResults = await searchAssets(query, otherParams);
  
  // Get metadata results
  const metadataResults = await searchMetadata({ query }, indexerAddress, indexerChainId);
  
  // Combine and return
  res.json({
    assets: assetResults,
    metadata: metadataResults,
  });
});
```

### Frontend Search Integration

The frontend service (`search-web/src/services/metadataSearch.ts`) provides:
- `searchMetadata()` - Search metadata across chains
- `getVaultMetadataAllChains()` - Get all metadata for a vault
- `getVaultMetadataOnChain()` - Get metadata for specific chain

---

## 🎨 Frontend Metadata Editing

### Setup

1. **Add Route**
The metadata editing page is at `/profile/metadata`

2. **Add Navigation Link**
```tsx
// In your profile navigation
<Link href="/profile/metadata">Edit Metadata</Link>
```

3. **Environment Variables**
```env
NEXT_PUBLIC_DEFAULT_CHAIN_ID=1
NEXT_PUBLIC_METADATA_REGISTRY_ADDRESS=0x...
NEXT_PUBLIC_METADATA_NFT_ADDRESS=0x...
NEXT_PUBLIC_SEARCH_INDEXER_ADDRESS=0x...
NEXT_PUBLIC_INDEXER_CHAIN_ID=1
```

### Features

- **Edit Form**: Title, description, avatar, banner, social links, bio, tags
- **Tag Management**: Add/remove tags
- **Transaction Handling**: Submits transaction, waits for confirmation
- **Auto-reload**: Reloads metadata after update to show new token ID

### Usage Flow

1. User navigates to `/profile/metadata`
2. Form loads current metadata (if exists)
3. User edits fields
4. User clicks "Update Metadata"
5. Transaction submitted to blockchain
6. New MetadataNFT minted, old one burned
7. Metadata reloaded to show new token ID

---

## 🔗 Integration with Existing Search

### Update Asset Search Results

When displaying search results, include metadata:

```tsx
// In search results component
import { getVaultMetadataAllChains } from '@/services/metadataSearch';

// When displaying creator info
const metadata = await getVaultMetadataAllChains(creatorVault, indexerAddress, indexerChainId);
const currentMetadata = metadata.find(m => m.chainId === currentChainId) || metadata[0];

// Display metadata
<CreatorCard
  title={currentMetadata.metadata?.title}
  avatar={currentMetadata.metadata?.avatarUri}
  bio={currentMetadata.metadata?.bio}
  // ... other fields
/>
```

### Search Results Linking

Search results should link to metadata NFTs:
```tsx
<Link href={`/metadata/${chainId}/${vault}/${tokenId}`}>
  View Metadata NFT
</Link>
```

Or link to explorer:
```tsx
const explorerUrl = getExplorerUrl(chainId);
<Link href={`${explorerUrl}/address/${metadataNFTAddress}/token/${tokenId}`}>
  View on Explorer
</Link>
```

---

## 📊 Database Schema (Optional)

If you want to cache metadata in your database:

```javascript
// MongoDB schema example
{
  vault: String, // Vault address
  chainId: Number,
  tokenId: Number,
  metadataUri: String,
  metadata: {
    title: String,
    description: String,
    avatarUri: String,
    bannerUri: String,
    website: String,
    twitter: String,
    instagram: String,
    bio: String,
    tags: [String],
  },
  timestamp: Date,
  isActive: Boolean,
}
```

Index on: `vault`, `chainId`, `tokenId`, `isActive`

---

## 🚀 Deployment Checklist

### Backend
- [ ] Deploy MetadataNFT contracts on all target chains
- [ ] Deploy MetadataRegistry contracts on all target chains
- [ ] Deploy CrossChainSearchIndexer contract (on main chain)
- [ ] Register all chain registries with indexer
- [ ] Configure environment variables
- [ ] Start metadata indexer worker
- [ ] Verify events are being indexed

### Frontend
- [ ] Add metadata editing page route
- [ ] Add navigation link
- [ ] Configure contract addresses
- [ ] Test metadata editing flow
- [ ] Test search integration
- [ ] Update search results to show metadata

### Testing
- [ ] Test metadata update (mint new, burn old)
- [ ] Test cross-chain search
- [ ] Test search API integration
- [ ] Test frontend editing
- [ ] Verify metadata appears in search results

---

## 🔍 Monitoring

### Backend Indexer
- Monitor event processing rate
- Check for failed transactions
- Monitor RabbitMQ queue depth
- Track indexing lag

### Search Performance
- Monitor search query response times
- Track cross-chain query success rate
- Monitor metadata cache hit rate

---

## 📝 Notes

1. **Gas Costs**: Each metadata update costs gas (mint + burn)
2. **IPFS**: Consider uploading metadata to IPFS for permanence
3. **Caching**: Cache metadata in database for faster search
4. **Rate Limiting**: Consider rate limiting metadata updates
5. **Validation**: Validate metadata URIs and content before submission

---

**Status**: Implementation files created, ready for deployment and testing


