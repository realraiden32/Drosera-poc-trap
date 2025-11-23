// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

import {ITrap} from "drosera-contracts/interfaces/ITrap.sol";

interface IERC20 {
        function balanceOf(address account) external view returns (uint256);
}

contract FaucetDrainTrap is ITrap {
        address public token;
            address public walletToMonitor;
                uint256 public lastBalance;
                    uint256 public drainThreshold; // e.g., trigger if balance drops more than X

                        constructor() {
                                    // ⚠️ No constructor arguments allowed — Drosera requirement
                                            // You will set values using collect() instead
                                                    token = address(0);
                                                            walletToMonitor = address(0);
                                                                    lastBalance = 0;
                                                                            drainThreshold = 0;
                        }

                            // Called by Drosera agent to collect state
                                function collect() external override returns (bytes memory) {
                                            if (token == address(0) || walletToMonitor == address(0)) {
                                                            return abi.encode(uint256(0), uint256(0), uint256(0));
                                            }

                                                    uint256 current = IERC20(token).balanceOf(walletToMonitor);
                                                            uint256 previous = lastBalance;

                                                                    // update lastBalance
                                                                            lastBalance = current;

                                                                                    return abi.encode(previous, current, drainThreshold);
                                }

                                    // Drosera checks if response is needed
                                        function shouldRespond(bytes calldata data)
                                                external
                                                        pure
                                                                override
                                                                        returns (bool)
                                                                            {
                                                                                        (uint256 previous, uint256 current, uint256 threshold) =
                                                                                                    abi.decode(data, (uint256, uint256, uint256));

                                                                                                            if (previous == 0 || threshold == 0) {
                                                                                                                            return false;
                                                                                                            }

                                                                                                                    // trigger if previous - current >= threshold
                                                                                                                            if (previous > current && (previous - current) >= threshold) {
                                                                                                                                            return true;
                                                                                                                            }

                                                                                                                                    return false;
                                                                            }
}
                                                                                                                            }
                                                                                                            }
                                                                            }
                                            }
                                }
                        }
}
}