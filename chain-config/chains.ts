import { ChainConfig } from './types';

export const SUPPORTED_CHAINS: ChainConfig[] = [
  {
    id: 1,
    name: 'Ethereum Mainnet',
    rpcUrl: process.env.NEXT_PUBLIC_ETH_RPC_URL || 'https://eth.llamarpc.com',
    explorerUrl: 'https://etherscan.io',
    nativeCurrency: { name: 'Ether', symbol: 'ETH', decimals: 18 },
    blockExplorerApiUrl: 'https://api.etherscan.io',
  },
  {
    id: 137,
    name: 'Polygon',
    rpcUrl: process.env.NEXT_PUBLIC_POLYGON_RPC_URL || 'https://polygon.llamarpc.com',
    explorerUrl: 'https://polygonscan.com',
    nativeCurrency: { name: 'MATIC', symbol: 'MATIC', decimals: 18 },
    blockExplorerApiUrl: 'https://api.polygonscan.com',
  },
  {
    id: 42161,
    name: 'Arbitrum One',
    rpcUrl: process.env.NEXT_PUBLIC_ARBITRUM_RPC_URL || 'https://arb1.arbitrum.io/rpc',
    explorerUrl: 'https://arbiscan.io',
    nativeCurrency: { name: 'Ether', symbol: 'ETH', decimals: 18 },
    blockExplorerApiUrl: 'https://api.arbiscan.io',
  },
  {
    id: 8453,
    name: 'Base',
    rpcUrl: process.env.NEXT_PUBLIC_BASE_RPC_URL || 'https://mainnet.base.org',
    explorerUrl: 'https://basescan.org',
    nativeCurrency: { name: 'Ether', symbol: 'ETH', decimals: 18 },
    blockExplorerApiUrl: 'https://api.basescan.org',
  },
  {
    id: 10,
    name: 'Optimism',
    rpcUrl: process.env.NEXT_PUBLIC_OPTIMISM_RPC_URL || 'https://mainnet.optimism.io',
    explorerUrl: 'https://optimistic.etherscan.io',
    nativeCurrency: { name: 'Ether', symbol: 'ETH', decimals: 18 },
    blockExplorerApiUrl: 'https://api-optimistic.etherscan.io',
  },
  // Add more chains as needed (XRP EVM, etc.)
];

export const DEFAULT_CHAIN_ID = parseInt(
  process.env.NEXT_PUBLIC_DEFAULT_CHAIN_ID || '1',
  10
);

export const getChainConfig = (chainId: number): ChainConfig | null => {
  return SUPPORTED_CHAINS.find(chain => chain.id === chainId) || null;
};

export const getDefaultChain = (): ChainConfig => {
  const chain = getChainConfig(DEFAULT_CHAIN_ID);
  if (!chain) {
    // Fallback to first chain if default not found
    return SUPPORTED_CHAINS[0];
  }
  return chain;
};

export const getAllSupportedChains = (): ChainConfig[] => {
  return SUPPORTED_CHAINS;
};


