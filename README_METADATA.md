# Metadata NFT System - Quick Start Guide

## 🎯 Overview

Complete implementation of editable metadata system with NFT versioning and cross-chain search.

## ✅ What's Been Created

### Backend Indexer
- **Location**: `studio-worker/src/workers/metadataIndexer/`
- **Purpose**: Listens to blockchain events and indexes metadata across chains
- **Start**: `npm run dev metadataIndexer`

### Frontend Services
- **Search Service**: `search-web/src/services/metadataSearch.ts`
- **Update Service**: `studio-web/src/services/metadata.ts`
- **Redux Integration**: Metadata slice and sagas added to search-web store

### Frontend UI
- **Editing Page**: `studio-web/src/app/(main)/profile/metadata/page.tsx`
- **Route**: `/profile/metadata`

## 🚀 Quick Setup

### 1. Install Dependencies

```bash
# Backend
cd studio-worker
npm install ethers@^6.9.0

# Frontend (if needed)
cd studio-web
npm install  # ethers should already be installed
```

### 2. Configure Environment

**Backend** (`studio-worker/.env`):
```env
ETH_RPC_URL=https://...
POLYGON_RPC_URL=https://...
ETH_METADATA_REGISTRY=0x...
ETH_METADATA_NFT=0x...
SEARCH_INDEXER_ADDRESS=0x...
INDEXER_CHAIN_ID=1
```

**Frontend** (`studio-web/.env.local`):
```env
NEXT_PUBLIC_DEFAULT_CHAIN_ID=1
NEXT_PUBLIC_METADATA_REGISTRY_ADDRESS=0x...
NEXT_PUBLIC_METADATA_NFT_ADDRESS=0x...
```

**Search Frontend** (`search-web/.env.local`):
```env
NEXT_PUBLIC_SEARCH_INDEXER_ADDRESS=0x...
NEXT_PUBLIC_INDEXER_CHAIN_ID=1
```

### 3. Update contracts.json

Add to `contracts/contracts.json`:
```json
{
  "1": {
    "MetadataNFT": "0x...",
    "MetadataRegistry": "0x...",
    "CrossChainSearchIndexer": "0x..."
  }
}
```

### 4. Start Services

```bash
# Backend indexer
cd studio-worker
npm run dev metadataIndexer

# Frontend (in separate terminals)
cd studio-web
npm run dev

cd search-web
npm run dev
```

## 📖 Usage

### Edit Metadata
1. Navigate to `/profile/metadata` in studio-web
2. Connect wallet
3. Fill in metadata fields
4. Click "Update Metadata"
5. Confirm transaction
6. New NFT minted, old one burned

### Search Metadata
```typescript
import { searchMetadata } from '@/services/metadataSearch';

const results = await searchMetadata({
  query: 'search term',
  vault: '0x...',
}, indexerAddress, indexerChainId);
```

## 📚 Documentation

- **Full Documentation**: `METADATA_SYSTEM.md`
- **Implementation Guide**: `IMPLEMENTATION_GUIDE.md`
- **Summary**: `METADATA_IMPLEMENTATION_SUMMARY.md`

## ⚠️ Important Notes

1. **Contract Deployment**: Deploy contracts before using
2. **Contract Addresses**: Must be in `contracts.json`
3. **Wallet Connection**: Users must connect wallet to edit
4. **Gas Costs**: Each update costs gas (mint + burn)
5. **IPFS**: Consider using IPFS for metadata storage

---

**Status**: ✅ Complete and ready for deployment


