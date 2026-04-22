  CREATE DATABASE SS2_BAI4;
USE SS2_BAI4;


CREATE TABLE wallets (
    wallet_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    
    user_id BIGINT NOT NULL,
    
    balance DECIMAL(15,2) NOT NULL DEFAULT 0,
    
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    

    CONSTRAINT uq_wallet_user UNIQUE (user_id),
    
    -- Không cho phép số dư âm
    CONSTRAINT chk_balance_non_negative CHECK (balance >= 0)
);




CREATE TABLE transactions (
    transaction_id BIGINT AUTO_INCREMENT PRIMARY KEY,
    
    wallet_id BIGINT NOT NULL,
    
    transaction_type VARCHAR(20) NOT NULL,
    
    amount DECIMAL(15,2) NOT NULL,
    
    status VARCHAR(20) NOT NULL DEFAULT 'PENDING',
    
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    
    CONSTRAINT fk_wallet_transaction 
        FOREIGN KEY (wallet_id) REFERENCES wallets(wallet_id),
    
    CONSTRAINT chk_transaction_type 
        CHECK (transaction_type IN ('DEPOSIT', 'WITHDRAW', 'PAYMENT')),
    
    CONSTRAINT chk_amount_positive 
        CHECK (amount > 0),
    
    
    CONSTRAINT chk_status 
        CHECK (status IN ('PENDING', 'SUCCESS', 'FAILED'))
);