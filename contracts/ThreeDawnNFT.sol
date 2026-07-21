// SPDX-License-Identifier: MIT
pragma solidity ^0.8.24;

import "@openzeppelin/contracts/token/ERC721/ERC721.sol";
import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/**
 * @title ThreeDawnNFT
 * @notice Official 3Dawn collection — AI-generated 3D assets on Robinhood Chain
 * @dev ERC-721 with open minting. Any wallet can call mint(); fee defaults to 0.
 *
 * Deployment target:
 *   Chain ID: 4663 (Robinhood Chain mainnet)
 *   RPC:      https://rpc.mainnet.chain.robinhood.com
 *   Explorer: https://robinhoodchain.blockscout.com
 */
contract ThreeDawnNFT is ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;

    /// @notice Platform mint fee in wei (default: 0 — free to mint)
    uint256 public mintFee;

    /// @notice Emitted on every successful mint
    event AssetMinted(address indexed creator, uint256 indexed tokenId, string tokenURI);

    constructor() ERC721("3Dawn", "3DWN") Ownable(msg.sender) {
        mintFee = 0;
    }

    /**
     * @notice Mint a new 3Dawn NFT directly from your wallet
     * @param to         Recipient address (typically msg.sender)
     * @param _tokenURI  Metadata URI returned by the 3Dawn API
     * @return tokenId   The newly minted token ID (sequential, starts at 0)
     */
    function mint(address to, string memory _tokenURI) public payable returns (uint256) {
        require(msg.value >= mintFee, "3Dawn: insufficient mint fee");

        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
        _setTokenURI(tokenId, _tokenURI);

        emit AssetMinted(to, tokenId, _tokenURI);
        return tokenId;
    }

    /// @notice Owner can update the mint fee
    function setMintFee(uint256 _mintFee) external onlyOwner {
        mintFee = _mintFee;
    }

    /// @notice Owner can withdraw accumulated fees
    function withdraw() external onlyOwner {
        uint256 balance = address(this).balance;
        require(balance > 0, "3Dawn: nothing to withdraw");
        payable(owner()).transfer(balance);
    }

    /// @notice Total tokens minted so far
    function totalSupply() external view returns (uint256) {
        return _nextTokenId;
    }
}
