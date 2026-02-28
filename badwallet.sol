

contract SimpleSmartWallet {
	address public walletOwner;
	
	constructor() payable {
		walletOwner = msg.sender;
	}
	
	function transfer(address payable _to , uint _amount ) public {
		require(tx.origin = walletOwner, "Only Owner");
		
		(bool sent, ) = _to .call {value: _amount } ("");
		require(Sent, "Failed");
		
		}
		
}