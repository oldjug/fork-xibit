export interface ChainConfig {
  id: number;
  name: string;
  rpcUrl: string;
  explorerUrl: string;
  nativeCurrency: {
    name: string;
    symbol: string;
    decimals: number;
  };
  contracts?: {
    [contractName: string]: string; // contract address
  };
  blockExplorerApiUrl?: string;
}

export interface ChainProvider {
  getChainConfig(chainId: number): ChainConfig | null;
  getDefaultChain(): ChainConfig;
  getAllSupportedChains(): ChainConfig[];
}


