class LFUCache {
    var capacity: Int
    
    var minFrequency = 0

    var keyToNode = [Int: Node]()
    var frequencyToList = [Int: DoublyLinkedList]()

    init(_ capacity: Int) {
        self.capacity = capacity
    }

    func get(_ key: Int) -> Int {
        guard let node = keyToNode[key] else { return -1 }

        updateFrequency(node)

        return node.value
    }

    func put(_ key: Int, _ value: Int) {

        if capacity == 0 { return }

        if let node = keyToNode[key] {
            node.value = value
            updateFrequency(node)
            return 
        }

        if capacity == keyToNode.count {
            let list = frequencyToList[minFrequency]!
            let nodeToRemove = list.tail.prev!

            list.remove(nodeToRemove)
            keyToNode.removeValue(forKey: nodeToRemove.key)
        }

        let newNode = Node(key,value)
        keyToNode[key] = newNode

        if let list = frequencyToList[newNode.frequency] {
            list.insertAtHead(newNode)
        } else {
            let newList = DoublyLinkedList()
            newList.insertAtHead(newNode)
            frequencyToList[newNode.frequency] = newList
        }

        minFrequency = 1
    }

    private func updateFrequency(_ node: Node) {
        let frequency = node.frequency
        guard let list = frequencyToList[frequency] else {
            return
        }

        list.remove(node)
        node.frequency += 1

        if let nextList = frequencyToList[frequency+1] {
            nextList.insertAtHead(node)
        } else {
            let newList = DoublyLinkedList()
            newList.insertAtHead(node)
            frequencyToList[frequency+1] = newList
        }

        if frequency == minFrequency && list.isEmpty {
            minFrequency += 1
        }
    }

    class Node {
        var key: Int
        var value: Int
        var frequency: Int = 1
        var prev: Node?
        var next: Node?

        init(_ key: Int, _ value: Int) {
            self.key = key
            self.value = value
        }

    }

    class DoublyLinkedList {
        var head = Node(-1,-1)
        var tail = Node(-1,-1)


        init() {
           head.next = tail
           tail.prev = head
        }

        func insertAtHead(_ node: Node) {
            var nextNode = head.next

            node.next = nextNode
            nextNode?.prev = node

            head.next = node
            node.prev = head
        }

        func remove(_ node: Node) {
            node.prev?.next = node.next
            node.next?.prev = node.prev

            node.prev = nil
            node.next = nil
        }
        
        var isEmpty: Bool {
           head.next === tail
        }
    }
}

/**
 * Your LFUCache object will be instantiated and called as such:
 * let obj = LFUCache(capacity)
 * let ret_1: Int = obj.get(key)
 * obj.put(key, value)
 */
