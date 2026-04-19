# Project File Tree

```
fork xibit/
├── chain-config/
│   ├── chains.ts
│   ├── index.ts
│   └── types.ts
│
├── contracts/
│   ├── contracts/
│   │   ├── BlockList.sol
│   │   ├── ContractRegistry.sol
│   │   ├── CoreLock.sol
│   │   ├── CoreStake.sol
│   │   ├── CoreVestV2.sol
│   │   ├── MessageClient.sol
│   │   ├── SupplySentry.sol
│   │   ├── UnorderedAddressKeySet.sol
│   │   ├── UnorderedStringKeySet.sol
│   │   ├── ValidatorRegistry.sol
│   │   ├── VERSE.sol
│   │   ├── VIBE.sol
│   │   ├── VitruveoRouter.sol
│   │   ├── Vortex.sol
│   │   ├── VTROStake.sol
│   │   ├── VTRU.sol
│   │   ├── VTRUBridged.sol
│   │   ├── VUSD.sol
│   │   └── wVTRU.sol
│   ├── scripts/
│   │   └── tasks.js
│   ├── contracts.json
│   ├── hardhat.config.js
│   ├── package.json
│   └── README.md
│
├── creator-contracts/
│   ├── contracts/
│   │   ├── AppRegistry.old
│   │   ├── AssetRegistry.sol
│   │   ├── CollectorCredit.sol
│   │   ├── CreatorVault.sol
│   │   ├── CreatorVaultBeacon.sol
│   │   ├── CreatorVaultFactory.sol
│   │   ├── CrossChainSearchIndexer.sol
│   │   ├── Interfaces.sol
│   │   ├── LicenseRegistry.sol
│   │   ├── MediaRegistry.sol
│   │   ├── MetadataNFT.sol
│   │   ├── MetadataRegistry.sol
│   │   └── UnorderedStringKeySet.sol
│   ├── scripts/
│   │   ├── apps/
│   │   │   ├── deploy.js
│   │   │   └── upgrade.js
│   │   ├── assets/
│   │   │   ├── deploy.js
│   │   │   └── upgrade.js
│   │   ├── credit/
│   │   │   ├── deploy.js
│   │   │   ├── transfer-data.json
│   │   │   ├── transfers.js
│   │   │   └── upgrade.js
│   │   ├── factory/
│   │   │   ├── arguments-test.js
│   │   │   ├── arguments.js
│   │   │   ├── deploy.js
│   │   │   ├── test.js
│   │   │   └── upgrade.js
│   │   ├── licenses/
│   │   │   ├── deploy.js
│   │   │   └── upgrade.js
│   │   ├── media/
│   │   │   ├── deploy.js
│   │   │   └── upgrade.js
│   │   ├── registry/
│   │   │   └── deploy.js
│   │   ├── allowVaults.js
│   │   ├── analyzeVaults.js
│   │   ├── blockVaults.js
│   │   ├── bridge.js
│   │   ├── consignAsset.js
│   │   ├── creatorCredit.js
│   │   ├── creatorVault.js
│   │   ├── deployBatch.js
│   │   ├── mintAsset.js
│   │   ├── testmain.js
│   │   └── updateBatch.js
│   ├── friends.json
│   ├── hardhat.config.js
│   ├── package.json
│   ├── review.csv
│   ├── review.json
│   └── vault-config.json
│
├── search-web/                    # Next.js search application
│   ├── src/
│   │   ├── app/                   # Next.js app router
│   │   │   ├── components/        # React components
│   │   │   ├── [username]/       # User profile pages
│   │   │   ├── folio/             # Portfolio pages
│   │   │   ├── stacks/            # Stack pages
│   │   │   └── stores/            # Store pages
│   │   ├── chain-config/
│   │   ├── constants/
│   │   ├── features/              # Redux features
│   │   ├── i18n/                  # Internationalization
│   │   ├── services/
│   │   ├── store/                 # Redux store
│   │   └── utils/
│   ├── public/
│   │   ├── audios/
│   │   ├── data/
│   │   └── images/
│   ├── next.config.js
│   ├── package.json
│   └── tailwind.config.ts
│
├── slideshow-web/                 # Vite/React slideshow app
│   ├── src/
│   │   ├── components/
│   │   ├── layouts/
│   │   ├── animations/
│   │   ├── constants/
│   │   └── utils/
│   ├── public/
│   ├── vite.config.ts
│   ├── package.json
│   └── tailwind.config.js
│
├── studio-web/                    # Next.js studio application
│   ├── src/
│   │   ├── app/
│   │   │   ├── (main)/            # Main layout group
│   │   │   │   ├── components/    # UI components
│   │   │   │   ├── consign/       # Consignment flow
│   │   │   │   ├── stores/        # Store management
│   │   │   │   ├── profile/       # User profile
│   │   │   │   └── layout/        # Layout components
│   │   │   ├── login/             # Authentication
│   │   │   └── home/              # Home page
│   │   ├── chain-config/
│   │   ├── constants/
│   │   ├── features/              # Redux features
│   │   ├── i18n/
│   │   ├── services/
│   │   ├── store/
│   │   └── utils/
│   ├── public/
│   │   └── images/
│   ├── next.config.js
│   ├── package.json
│   └── tailwind.config.ts
│
├── studio-worker/                 # Background worker service
│   ├── src/
│   │   ├── workers/                # Worker implementations
│   │   │   ├── assetStorage/
│   │   │   ├── grid/
│   │   │   ├── mail/
│   │   │   ├── metadataIndexer/
│   │   │   ├── printOutputs/
│   │   │   ├── rss/
│   │   │   ├── storeStorage/
│   │   │   ├── templateStorage/
│   │   │   └── video/
│   │   ├── services/               # Service integrations
│   │   │   ├── aws/
│   │   │   ├── logger/
│   │   │   ├── rabbitmq/
│   │   │   └── sentry/
│   │   └── constants/
│   ├── docker-compose.yml
│   ├── Dockerfile.dev
│   ├── Dockerfile.production
│   └── package.json
│
├── find-chain-dependencies.ps1
│
├── IMPLEMENTATION_GUIDE.md
├── METADATA_COMPLETE.md
├── METADATA_IMPLEMENTATION_SUMMARY.md
├── METADATA_SYSTEM.md
├── README.md
├── README_METADATA.md
└── SMART_CONTRACTS_REPORT.md
```

## Project Structure Overview

### Smart Contracts
- **contracts/**: Core blockchain contracts (VTRU, VUSD, staking, etc.)
- **creator-contracts/**: Creator-focused contracts (vaults, assets, licenses, metadata)

### Web Applications
- **search-web/**: Next.js application for searching and browsing assets
- **slideshow-web/**: Vite/React application for displaying portfolios
- **studio-web/**: Next.js application for creators to manage assets and stores

### Backend Services
- **studio-worker/**: Node.js worker service for background tasks (image processing, metadata indexing, email, etc.)

### Configuration
- **chain-config/**: Shared blockchain configuration


