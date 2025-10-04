// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;
import "@openzeppelin/contracts/token/ERC721/IERC721.sol";
contract SimpleMarketplace {
  struct Listing { address seller; uint256 price; }
  mapping(address => mapping(uint256 => Listing)) public listings;
  event Listed(address indexed nft, uint256 indexed id, address seller, uint256 price);
  event Bought(address indexed nft, uint256 indexed id, address buyer, uint256 price);
  function list(address nft, uint256 id, uint256 price) external {
    IERC721(nft).transferFrom(msg.sender, address(this), id);
    listings[nft][id] = Listing(msg.sender, price);
    emit Listed(nft, id, msg.sender, price);
  }
  function buy(address nft, uint256 id) external payable {
    Listing memory l = listings[nft][id];
    require(l.price > 0, "Not listed");
    require(msg.value == l.price, "Wrong price");
    delete listings[nft][id];
    payable(l.seller).transfer(msg.value);
    IERC721(nft).transferFrom(address(this), msg.sender, id);
    emit Bought(nft, id, msg.sender, msg.value);
  }
}
