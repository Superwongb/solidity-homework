contract TokenUnoptimized {
mapping(address => uint256) public balances;
address public owner;
uint256 public totalSupply;
uint256 public feeRate = 100; // 1%
function transfer(
address to,
uint256 amount,
bytes memory data
// 应该⽤calldata
 ) external {
// 多次读取storage
require(balances[msg.sender] >= amount);
require(to != address(0));
require(msg.sender == owner || amount >= 100); 
 // 重复读取owner
//计算⼿续费时重复读取
uint256 fee = amount * feeRate / 10000; // 


balances[msg.sender] -= amount;
balances[to] += amount - fee;
balances[owner] += fee; 
totalSupply = totalSupply; 
 }
// Gas消耗：~80,000
}