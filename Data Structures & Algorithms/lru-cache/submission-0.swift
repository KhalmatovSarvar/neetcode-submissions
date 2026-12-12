class LRUCache {

    private var capacity: Int
    private var cache = [Int: Node]()

    private var head = Node(-1, -1)
    private var tail = Node(-1, -1)

    init(_ capacity: Int) {
        self.capacity = capacity

        head.next = tail
        tail.prev = head
    }

    func get(_ key: Int) -> Int {
        guard let node = cache[key] else { return -1 }
        moveToHead(node)
        return node.value
    }

    func put(_ key: Int, _ value: Int) {
        if let node = cache[key] {
            node.value = value
            moveToHead(node)
        } else {
            let node = Node(key,value)
            cache[key] = node
            
            insertAtHead(node)

            if cache.count > capacity {
                let lru = tail.prev!
                cache.removeValue(forKey: lru.key)
                remove(lru)
             }
        }

    }

    private func remove(_ node: Node) {
        let next = node.next
        let prev = node.prev

        prev?.next = next
        next?.prev = prev

        node.prev = nil
        node.next = nil
    }

    private func insertAtHead(_ node: Node) {
        let next = head.next

        head.next = node
        node.prev = head

        next?.prev = node
        node.next = next
    }

    private func moveToHead(_ node: Node) {
        remove(node)
        insertAtHead(node)
    }

    class Node {
    var key: Int
    var value: Int
    var prev: Node?
    var next: Node?

    init(_ key: Int, _ value: Int) {
        self.key = key
        self.value = value
        self.prev = nil
        self.next = nil
    }
}
}
