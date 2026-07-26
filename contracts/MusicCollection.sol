// SPDX-License-Identifier: MIT
pragma solidity ^0.8.17;

import "@openzeppelin/contracts/token/ERC721/extensions/ERC721URIStorage.sol";
import "@openzeppelin/contracts/access/Ownable.sol";

/// @title MusicCollection
/// @notice Minimal ERC-721 contract template for music NFTs following a Music Metadata convention.
/// The metadata is expected to follow a JSON schema with fields like: title, artist, album, duration, genre, year, attributes (array of trait_type/value).
contract MusicCollection is ERC721URIStorage, Ownable {
    uint256 private _nextTokenId;
    string private _baseTokenURI;

    event Minted(address indexed to, uint256 indexed tokenId, string tokenURI);

    constructor(string memory name_, string memory symbol_, string memory baseURI_) ERC721(name_, symbol_) {
        _baseTokenURI = baseURI_;
        _nextTokenId = 1;
    }

    /// @notice Set the base URI for tokenURI construction
    function setBaseURI(string memory baseURI_) external onlyOwner {
        _baseTokenURI = baseURI_;
    }

    /// @notice Mint a new token to `to` with an optional specific tokenURI (if empty, baseURI+id will be used)
    function mint(address to, string memory tokenURI_) external onlyOwner returns (uint256) {
        uint256 tokenId = _nextTokenId++;
        _safeMint(to, tokenId);
        if (bytes(tokenURI_).length > 0) {
            _setTokenURI(tokenId, tokenURI_);
        }
        emit Minted(to, tokenId, tokenURI_);
        return tokenId;
    }

    /// @notice Override tokenURI to respect base token URI when token-specific URI is unset
    function tokenURI(uint256 tokenId) public view override returns (string memory) {
        require(_exists(tokenId), "MusicCollection: URI query for nonexistent token");
        string memory tokenUri = super.tokenURI(tokenId);
        if (bytes(tokenUri).length > 0) {
            return tokenUri;
        }
        return string(abi.encodePacked(_baseTokenURI, _toString(tokenId), ".json"));
    }

    /// @dev helper to convert uint to string
    function _toString(uint256 value) internal pure returns (string memory) {
        // Inspired by OpenZeppelin's toString
        if (value == 0) {
            return "0";
        }
        uint256 temp = value;
        uint256 digits;
        while (temp != 0) {
            digits++;
            temp /= 10;
        }
        bytes memory buffer = new bytes(digits);
        while (value != 0) {
            digits -= 1;
            buffer[digits] = bytes1(uint8(48 + uint256(value % 10)));
            value /= 10;
        }
        return string(buffer);
    }
}

/*
Metadata example (JSON) expected to be served at baseURI/<tokenId>.json or as tokenURI for the token:
{
  "name": "Song Title",
  "description": "Description of the music NFT",
  "image": "https://.../cover.png",
  "animation_url": "https://.../track.mp3",
  "external_url": "https://.../song-page",
  "attributes": [
    {"trait_type": "artist", "value": "Artist Name"},
    {"trait_type": "album", "value": "Album Name"},
    {"trait_type": "duration", "value": "180"},
    {"trait_type": "genre", "value": "Electronic"},
    {"trait_type": "year", "value": "2026"}
  ]
}

Implementation notes:
- This contract is a minimal template; for production use consider additional features like royalties (EIP-2981), minting controls, pausability, on-chain metadata encoding, and gas optimizations.
- Deploy to testnet first and validate metadata served by baseURI before mainnet deployment as per SCRUM-13.
*/