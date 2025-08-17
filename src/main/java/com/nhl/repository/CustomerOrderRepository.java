package com.nhl.repository;

import com.nhl.model.CustomerOrder;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.stereotype.Repository;

import java.util.List;

@Repository
public interface CustomerOrderRepository extends JpaRepository<CustomerOrder, Long> {
    java.util.List<CustomerOrder> findByStatus(int status);
    java.util.List<CustomerOrder> findByFullnameAndStatus(String fullname, int status);
    List<CustomerOrder> findByUserIdAndStatus(Long userId, int status);
} 