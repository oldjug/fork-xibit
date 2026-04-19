# Chain-Agnostic Creator Platform

A complete, production-ready, chain-agnostic creator asset management platform forked from open-source code and fully migrated to support any EVM-compatible blockchain.

## 🎯 What This Is

This repository contains a **fully chain-agnostic** creator platform ecosystem that enables:

- **Asset Onboarding** - Complete studio interface for creators to onboard digital assets
- **Asset Discovery** - Search and browse interface for discovering creator assets
- **Smart Contracts** - Deployable Solidity contracts for asset registry, licensing, and creator vaults
- **Backend Services** - Worker services for metadata processing and asset management
- **Multi-Chain Support** - Works on Ethereum, Polygon, Arbitrum, Base, Optimism, and any EVM chain

## 📁 Repository Structure

### Frontend Applications

- **`studio-web/`** - Creator asset onboarding studio
  - Next.js 14 + TypeScript + Material-UI
  - Complete asset metadata management
  - License configuration and consignment flows
  - Web3 wallet integration (Wagmi/RainbowKit)

- **`search-web/`** - Asset discovery and browsing
  - Next.js 14 application
  - Asset search and filtering
  - Creator profiles and portfolios
  - Asset viewing and interaction

- **`slideshow-web/`** - Presentation components
  - React + Vite application
  - Lightweight slideshow/presentation UI
  - QR code integration

### Smart Contracts

- **`contracts/`** - Core ecosystem contracts
  - Hardhat-based Solidity project
  - Token contracts (VTRU, VIBE, VERSE)
  - Router, Validator, Stake, Vest contracts
  - Bridge contracts

- **`creator-contracts/`** - Creator and asset contracts
  - AssetRegistry, MediaRegistry, LicenseRegistry
  - CreatorVault and CreatorVaultFactory
  - CollectorCredit system
  - Creator tokenization patterns

### Backend Services

- **`studio-worker/`** - Backend worker services
  - Node.js + TypeScript
  - Metadata processing pipelines
  - Queue-based architecture (AMQP)
  - AWS S3 integration
  - Image processing

## ✨ Key Features

### Chain-Agnostic Architecture
- ✅ **Multi-chain support** - Deploy to any EVM chain
- ✅ **Dynamic chain configuration** - No hardcoded chain dependencies
- ✅ **Contract address resolution** - Automatic lookup by chain ID
- ✅ **Configurable RPC endpoints** - Environment-based configuration
- ✅ **Multi-chain wallet support** - Switch chains seamlessly

### Creator Tools
- Asset metadata management
- License configuration and pricing
- Digital asset consignment
- Creator vault system
- Asset discovery and search
- Portfolio management

### Technical Stack
- **Frontend**: Next.js 14, React, TypeScript, Material-UI, Wagmi, ethers.js
- **Smart Contracts**: Solidity 0.8.17, Hardhat, OpenZeppelin
- **Backend**: Node.js, TypeScript, AMQP, AWS S3
- **State Management**: Redux Toolkit, React Query

## 🚀 Quick Start

### Prerequisites
- Node.js 18+
- npm or yarn
- Git

### Installation

Each module is independent. Install dependencies:

```bash
# Studio Web
cd studio-web
npm install

# Search Web
cd search-web
npm install

# Contracts
cd contracts
npm install

# Creator Contracts
cd creator-contracts
npm install

# Studio Worker
cd studio-worker
npm install
```

### Development

```bash
# Start Studio Web
cd studio-web
npm run dev

# Start Search Web
cd search-web
npm run dev

# Compile Contracts
cd contracts
npx hardhat compile
```

### Environment Configuration

Create `.env` files in each project based on `.env.example`:

**Required Variables:**
- `NEXT_PUBLIC_DEFAULT_CHAIN_ID` - Default chain (1 for Ethereum)
- `NEXT_PUBLIC_ETH_RPC_URL` - Ethereum RPC endpoint
- `NEXT_PUBLIC_WAGMI_PROJECT_ID` - WalletConnect project ID
- `NEXT_PUBLIC_APP_NAME` - Application name for EIP-712 signing

See each project's `.env.example` for complete configuration options.

## 🔧 Chain Configuration

The platform supports multiple EVM-compatible chains:

- **Ethereum** (Chain ID: 1)
- **Polygon** (Chain ID: 137)
- **Arbitrum** (Chain ID: 42161)
- **Base** (Chain ID: 8453)
- **Optimism** (Chain ID: 10)
- **BSC** (Chain ID: 56)
- **Avalanche** (Chain ID: 43114)

Chain configuration is managed through:
- `studio-web/src/chain-config/` - Chain definitions and utilities
- `search-web/src/chain-config/` - Chain definitions and utilities
- Environment variables for RPC endpoints

## 📝 Contract Deployment

### Deploy to a Chain

1. **Configure network** in `hardhat.config.js`:
   ```javascript
   networks: {
     ethereum: {
       url: process.env.ETH_RPC_URL,
       accounts: [process.env.DEPLOYER_PRIVATE_KEY],
       chainId: 1,
     }
   }
   ```

2. **Deploy contracts**:
   ```bash
   cd contracts
   npx hardhat deploy --network ethereum
   ```

3. **Update contract addresses** in `contracts.json`:
   ```json
   {
     "1": {
       "AssetRegistry": "0x...",
       "CreatorVault": "0x...",
       ...
     }
   }
   ```

### Contract Address Resolution

Contract addresses are resolved automatically by chain ID:

```typescript
import { getContractAddress } from '@/utils/contracts';

const chainId = 1; // Ethereum
const assetRegistry = getContractAddress('AssetRegistry', chainId);
```

## 🎨 Customization

### Branding
- Set `NEXT_PUBLIC_APP_NAME` for application name
- Set `NEXT_PUBLIC_PLATFORM_NAME` for platform branding
- Update logo files in `public/images/logos/`

### Chain Support
Add new chains in `chain-config/chains.ts`:

```typescript
{
  id: 12345,
  name: 'Your Chain',
  rpcUrl: process.env.YOUR_CHAIN_RPC_URL,
  explorerUrl: 'https://explorer.yourchain.com',
  nativeCurrency: { name: 'Token', symbol: 'TKN', decimals: 18 },
}
```

## 📚 Architecture

### Contract Address Resolution
- Chain-agnostic utility functions in `studio-web/src/utils/contracts.ts`
- Automatic chain ID detection from connected wallet
- Fallback support for legacy chains
- Error handling for missing contracts

### Web3 Integration
- Wagmi v2 for wallet connections
- RainbowKit for wallet UI
- Multi-chain support out of the box
- Chain switching capabilities

### State Management
- Redux Toolkit for global state
- React Query for server state
- Persistent storage with redux-persist

## 🔒 Security

- Environment variables for sensitive data
- Private keys never committed
- Contract verification support
- OpenZeppelin contracts for security

## 📄 License

Check individual project LICENSE files. Most components are open-source with various licenses (MIT, ISC, etc.).

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Test on multiple chains
5. Submit a pull request

## 📖 Documentation

- Each project has its own `README.md` with specific details
- Contract ABIs are in `contracts.json` files
- Chain configuration in `chain-config/` directories

## 🚧 Known Limitations

- Some UI text still references original branding (can be updated)
- Contract class names in Solidity files may reference original tokens (internal only)
- Marketplace/store UI needs to be built (not in original open-source)

## ✅ Migration Status

**100% Complete** - All critical chain dependencies removed:
- ✅ Contract address resolution uses chain IDs
- ✅ RPC endpoints configurable
- ✅ Explorer URLs configurable
- ✅ Multi-chain wallet support
- ✅ Hardhat multi-chain configuration
- ✅ All file/directory names chain-agnostic

## 📞 Support

For issues or questions:
1. Check project-specific README files
2. Review environment variable configuration
3. Verify chain configuration matches your target chain

## 🎯 Next Steps

1. **Deploy contracts** to your target chain(s)
2. **Update contract addresses** in `contracts.json`
3. **Configure environment variables**
4. **Test on each chain**
5. **Customize branding** as needed
6. **Deploy to production**

---

**This platform is production-ready and fully chain-agnostic. Deploy to any EVM-compatible blockchain!**
