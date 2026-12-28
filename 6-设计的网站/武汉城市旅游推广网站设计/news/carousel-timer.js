document.addEventListener('DOMContentLoaded', () => {
    const carouselImages = document.querySelector('.carousel-images');
    const images = document.querySelectorAll('.carousel-images img');
    let currentIndex = 0;

    function updateCarousel() {
        const width = images[0].clientWidth;
        carouselImages.style.transform = `translateX(-${currentIndex * width}px)`;
    }

    // 自动轮播
    setInterval(() => {
        currentIndex = (currentIndex + 1) % images.length;
        updateCarousel();
    }, 5000);
});
document.addEventListener('DOMContentLoaded', () => {
    let timerInterval; // 保存计时器的间隔ID
    let elapsedTime = 0; // 记录总的时间（以秒为单位）

    const timerDisplay = document.getElementById('timer');
    const startButton = document.getElementById('startTimer');
    const stopButton = document.getElementById('stopTimer');
    const resetButton = document.getElementById('resetTimer');

    // 格式化时间（HH:MM:SS）
    const formatTime = (timeInSeconds) => {
        const hours = Math.floor(timeInSeconds / 3600);
        const minutes = Math.floor((timeInSeconds % 3600) / 60);
        const seconds = timeInSeconds % 60;

        // 使用 String.prototype.padStart 保证两位数格式
        return `${String(hours).padStart(2, '0')}:${String(minutes).padStart(2, '0')}:${String(seconds).padStart(2, '0')}`;
    };

    // 更新计时器显示
    const updateTimer = () => {
        timerDisplay.textContent = formatTime(elapsedTime);
    };

    // 启动计时器
    startButton.addEventListener('click', () => {
        if (!timerInterval) {
            timerInterval = setInterval(() => {
                elapsedTime++;
                updateTimer(); // 每秒更新一次显示
            }, 1000);
        }
    });

    // 暂停计时器
    stopButton.addEventListener('click', () => {
        clearInterval(timerInterval);
        timerInterval = null;
    });

    // 重置计时器
    resetButton.addEventListener('click', () => {
        clearInterval(timerInterval);
        timerInterval = null;
        elapsedTime = 0; // 重置时间为 0
        updateTimer(); // 更新显示
    });

    // 初始化计时器显示
    updateTimer();
});
document.addEventListener('DOMContentLoaded', () => {
    const currentTimeDisplay = document.getElementById('currentTime');

    // 格式化时间为 YYYY-MM-DD HH:mm:ss
    const formatTime = (date) => {
        const year = date.getFullYear();
        const month = String(date.getMonth() + 1).padStart(2, '0');
        const day = String(date.getDate()).padStart(2, '0');
        const hours = String(date.getHours()).padStart(2, '0');
        const minutes = String(date.getMinutes()).padStart(2, '0');
        const seconds = String(date.getSeconds()).padStart(2, '0');
        return `${year}-${month}-${day} ${hours}:${minutes}:${seconds}`;
    };

    // 更新时间显示器
    const updateCurrentTime = () => {
        const now = new Date();
        currentTimeDisplay.textContent = formatTime(now);
    };

    // 每秒更新一次时间
    setInterval(updateCurrentTime, 1000);

    // 初始化显示
    updateCurrentTime();
});
