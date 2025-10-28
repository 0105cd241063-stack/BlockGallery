// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title BlockGallery
 * @dev A decentralized gallery allowing artists to upload, manage, and display their artworks on the blockchain.
 */
contract BlockGallery {

    // Struct to represent each artwork
    struct Artwork {
        uint256 id;
        string title;
        string imageURL;
        address artist;
        uint256 timestamp;
    }

    // State variables
    uint256 public nextArtworkId;
    mapping(uint256 => Artwork) public artworks;
    mapping(address => uint256[]) public artistArtworks;

    // Events
    event ArtworkAdded(uint256 indexed id, string title, address indexed artist);
    event ArtworkRemoved(uint256 indexed id, address indexed artist);

    /**
     * @notice Adds a new artwork to the gallery
     * @param _title The title of the artwork
     * @param _imageURL The image URL or IPFS hash
     */
    function addArtwork(string memory _title, string memory _imageURL) external {
        require(bytes(_title).length > 0, "Title cannot be empty");
        require(bytes(_imageURL).length > 0, "Image URL cannot be empty");

        uint256 artworkId = nextArtworkId++;
        artworks[artworkId] = Artwork({
            id: artworkId,
            title: _title,
            imageURL: _imageURL,
            artist: msg.sender,
            timestamp: block.timestamp
        });

        artistArtworks[msg.sender].push(artworkId);

        emit ArtworkAdded(artworkId, _title, msg.sender);
    }

    /**
     * @notice Removes an artwork created by the artist
     * @param _id The ID of the artwork to remove
     */
    function removeArtwork(uint256 _id) external {
        Artwork memory art = artworks[_id];
        require(art.artist == msg.sender, "Only the artist can remove their artwork");

        delete artworks[_id];
        emit ArtworkRemoved(_id, msg.sender);
    }

    /**
     * @notice Returns all artwork IDs created by a specific artist
     * @param _artist The address of the artist
     * @return The list of artwork IDs owned by the artist
     */
    function getArtworksByArtist(address _artist) external view returns (uint256[] memory) {
        return artistArtworks[_artist];
    }
}
