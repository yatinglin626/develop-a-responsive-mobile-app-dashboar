pragma solidity ^0.8.0;

interface IResponsiveMobileAppDashboard {
    // Function to register a new user
    function registerUser(string memory _username, string memory _password) external returns (bool);

    // Function to login a user
    function loginUser(string memory _username, string memory _password) external returns (bool);

    // Function to get dashboard data for a user
    function getDashboardData(address _userAddress) external view returns (string memory);

    // Function to update dashboard data for a user
    function updateDashboardData(address _userAddress, string memory _newData) external returns (bool);

    // Function to get list of all users
    function getAllUsers() external view returns (address[] memory);

    // Function to get user details
    function getUserDetails(address _userAddress) external view returns (string memory _username, string memory _password);
}

contract ResponsiveMobileAppDashboard {
    address private owner;
    mapping(address => string) public userData;
    mapping(address => string) public userPassword;

    constructor() {
        owner = msg.sender;
    }

    // Function to register a new user
    function registerUser(string memory _username, string memory _password) public returns (bool) {
        require(!_exists(_username), "User already exists");
        userData[msg.sender] = _username;
        userPassword[msg.sender] = _password;
        return true;
    }

    // Function to login a user
    function loginUser(string memory _username, string memory _password) public returns (bool) {
        require(_exists(_username), "User does not exist");
        require(keccak256(abi.encodePacked(userPassword[msg.sender])) == keccak256(abi.encodePacked(_password)), "Incorrect password");
        return true;
    }

    // Function to get dashboard data for a user
    function getDashboardData(address _userAddress) public view returns (string memory) {
        return userData[_userAddress];
    }

    // Function to update dashboard data for a user
    function updateDashboardData(address _userAddress, string memory _newData) public returns (bool) {
        userData[_userAddress] = _newData;
        return true;
    }

    // Function to get list of all users
    function getAllUsers() public view returns (address[] memory) {
        address[] memory users = new address[](userData.length);
        for (uint i = 0; i < userData.length; i++) {
            users[i] = address(uint160(uint256(userData[i])));
        }
        return users;
    }

    // Function to get user details
    function getUserDetails(address _userAddress) public view returns (string memory, string memory) {
        return (userData[_userAddress], userPassword[_userAddress]);
    }

    // Helper function to check if user exists
    function _exists(string memory _username) internal view returns (bool) {
        for (address user in userData) {
            if (keccak256(abi.encodePacked(userData[user])) == keccak256(abi.encodePacked(_username))) {
                return true;
            }
        }
        return false;
    }
}