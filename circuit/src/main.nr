use dep::std;

// ZK-Voting Circuit for Web3 Village
fn main(
    secret_pin: Field, 
    vote_choice: u8, 
    proposal_id: pub Field
) -> pub Field {
    
    // 1. Verify villager's PIN is valid (simple check, must not be 0)
    assert(secret_pin != 0);

    // 2. Verify the vote choice is valid (Only Option 1 or Option 2)
    assert((vote_choice == 1) | (vote_choice == 2));

    // 3. Generate Nullifier to prevent double-voting on the same proposal
    let nullifier = std::hash::pedersen_hash([secret_pin, proposal_id]);

    // Return the nullifier to the public state to mark this user as "Voted"
    nullifier
}

// ==========================================
// TEST CASES (TDD)
// ==========================================

#[test]
fn test_valid_vote() {
    // Valid PIN 999, votes for Option 1, on Proposal ID 10
    let generated_nullifier = main(999, 1, 10);
    assert(generated_nullifier != 0);
}

#[test(should_fail)]
fn test_invalid_vote_choice() {
    // Valid PIN, but tries to vote Option 3 (which doesn't exist)
    let _ = main(999, 3, 10);
}

#[test(should_fail)]
fn test_invalid_voter() {
    // Invalid PIN (0) trying to vote
    let _ = main(0, 1, 10);
}
