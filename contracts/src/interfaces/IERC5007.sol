// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

/**
 * @title EIP-5007: Time NFT
 * @notice NFTs with built-in time bounds
 * @dev See https://eips.ethereum.org/EIPS/eip-5007
 *
 * In LIMINAL, this enables:
 * - Native expiry for memories (endTime = ghost time)
 * - Crystallization extends endTime
 * - Query time bounds without external state
 */
interface IERC5007 {
    /**
     * @notice Get the start time of an NFT
     * @param tokenId The NFT token ID
     * @return The start time as a Unix timestamp
     */
    function startTime(uint256 tokenId) external view returns (uint64);

    /**
     * @notice Get the end time of an NFT
     * @param tokenId The NFT token ID
     * @return The end time as a Unix timestamp
     */
    function endTime(uint256 tokenId) external view returns (uint64);
}

/**
 * @title EIP-5007 Extension: Time NFT with Set
 * @notice Allows modifying time bounds
 */
interface IERC5007Composable is IERC5007 {
    /**
     * @notice Set the time bounds of an NFT
     * @dev Only callable by authorized parties (e.g., on crystallize)
     * @param tokenId The NFT token ID
     * @param startTime_ New start time
     * @param endTime_ New end time
     */
    function setTime(uint256 tokenId, uint64 startTime_, uint64 endTime_) external;
}
