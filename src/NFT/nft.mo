import Debug "mo:base/Debug";
import Principal "mo:base/Principal";

// Actor class for individual NFTs
actor class NFT(
    name : Text,
    owner : Principal,
    content : [Nat8]
) = this {

  // Transient fields: in-memory only
  private var itemName : Text = name;
  private var nftOwner : Principal = owner;
  private var imageBytes : [Nat8] = content;

  // Query to get NFT name
  public query func getName() : async Text {
    return itemName;
  };

  // Query to get NFT owner
  public query func getOwner() : async Principal {
    return nftOwner;
  };

  // Query to get NFT image bytes
  public query func getAsset() : async [Nat8] {
    return imageBytes;
  };

  // Returns canister ID for this NFT
  public query func getCanisterId() : async Principal {
    return Principal.fromActor(this);
  };

  // Transfer ownership; only NFT owner can call
  public shared (msg) func transferOwnership(newOwner : Principal) : async Text {
    if (msg.caller == nftOwner) {
      nftOwner := newOwner;
      return "Success";
    } else {
      return "Error: Not initiated by NFT Owner.";
    };
  };
};
