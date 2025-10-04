# NFT Marketplace Starter (Base)

Minimal ERC721 + simple marketplace example.

## Steps
1. `npm ci`
2. `.env` from `.env.example`
3. `npm run compile`
4. Deploy: `npx hardhat run scripts/deploy-nft-marketplace.js --network baseSepolia`

## Advice
- Marketplace is custodial for simplicity; consider off-chain order books for production.
