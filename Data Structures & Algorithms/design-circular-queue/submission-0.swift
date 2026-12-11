
class MyCircularQueue {

    private var queue: [Int]
    private var capacity: Int
    private var head = 0
    private var tail = 0
    private var count = 0

    init(_ k: Int) {
        self.capacity = k
        self.queue = Array(repeating: -1, count: k)
    }

    func enQueue(_ value: Int) -> Bool {
        guard !isFull() else { return false }

        queue[tail] = value
        tail = (tail + 1) % capacity
        count += 1

        return true
    }

    func deQueue() -> Bool {
        guard !isEmpty() else { return false }

        head = (head + 1) % capacity
        count -= 1

        return true
    }

    func Front() -> Int {
        guard !isEmpty() else { return -1 }
        return queue[head]
    }

    func Rear() -> Int {
        guard !isEmpty() else { return -1 }
        return queue[(tail - 1 + capacity) % capacity]
    }

    func isEmpty() -> Bool {
        count == 0
    }

    func isFull() -> Bool {
        count == capacity
    }
}


/**
 * Your MyCircularQueue object will be instantiated and called as such:
 * let obj = MyCircularQueue(k)
 * let ret_1: Bool = obj.enQueue(value)
 * let ret_2: Bool = obj.deQueue()
 * let ret_3: Int = obj.Front()
 * let ret_4: Int = obj.Rear()
 * let ret_5: Bool = obj.isEmpty()
 * let ret_6: Bool = obj.isFull()
 */
