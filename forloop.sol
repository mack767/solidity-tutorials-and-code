



uint [] public numbersList = [1,2,3,4,5,6,7,8,9,10];

function checkMultiples(uint _number) public view returns (uint) {
	uint count 1;
	
	for(uint i=1; i < numbersList.length; i++) {
	
		if(checkMultipleValidity(numbersList[i], _number)) {
			count++;
		}
	}
	return count;
}