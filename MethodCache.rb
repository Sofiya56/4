class MethodCache
  def initialize(limit = 100)
    @limit = limit
    @store = {}
    @order = []
  end

  def fetch(key)
    if @store.key?(key)
      # Переміщуємо ключ в кінець (найсвіжіший)
      @order.delete(key)
      @order << key
      return @store[key]
    end

    value = yield
    @store[key] = value
    @order << key

    # Якщо перевищено ліміт — видаляємо найстаріший
    if @order.size > @limit
      oldest = @order.shift
      @store.delete(oldest)
    end

    value
  end
end

# приклад використання
cache = MethodCache.new(3)

def expensive_calc(n)
  sleep(1)
  n * n
end

[2, 3, 2, 4, 3].each do |x|
  result = cache.fetch(x) { expensive_calc(x) }
  puts "Результат для #{x}: #{result}"
end

