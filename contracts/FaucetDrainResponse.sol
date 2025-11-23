// SPDX-License-Identifier: MIT
pragma solidity ^0.8.20;

contract FaucetDrainResponse {
        event FaucetDrainDetected(
                    uint256 previousBalance,
                            uint256 currentBalance,
                                    uint256 threshold,
                                            uint256 timestamp
        );

            // Drosera will call this when shouldRespond == true
                function respondWithDrainAlert(
                            uint256 previousBalance,
                                    uint256 currentBalance,
                                            uint256 threshold
                ) external {
                            emit FaucetDrainDetected(
                                            previousBalance,
                                                        currentBalance,
                                                                    threshold,
                                                                                block.timestamp
                            );
                }
}
                            )
                }
                )
        )
}