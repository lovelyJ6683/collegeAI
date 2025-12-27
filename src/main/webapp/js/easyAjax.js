function simpleAJAX(method, url, data = null, headers = {}) {
    return new Promise((resolve, reject) => {
        const xhr = new XMLHttpRequest();
        xhr.open(method, url);

        // 只有在明确指定时才设置 JSON 头部
        if (!headers['Content-Type'] && data && typeof data === 'object') {
            // 改为表单编码格式，以便后端能通过 getParameter() 获取参数
            headers['Content-Type'] = 'application/x-www-form-urlencoded';
        }

        // 设置请求头
        Object.keys(headers).forEach(key => {
            xhr.setRequestHeader(key, headers[key]);
        });

        xhr.onload = () => {
            if (xhr.status >= 200 && xhr.status < 300) {
                try {
                    resolve(JSON.parse(xhr.responseText));
                } catch {
                    resolve(xhr.responseText);
                }
            } else {
                reject(new Error(`HTTP ${xhr.status}: ${xhr.statusText}`));
            }
        };

        xhr.onerror = () => reject(new Error('Network error'));

        // 发送数据
        if (data && headers['Content-Type'] === 'application/json') {
            xhr.send(JSON.stringify(data));
        } else if (data && typeof data === 'object') {
            // 转换为表单编码格式
            const formData = new URLSearchParams();
            Object.keys(data).forEach(key => {
                formData.append(key, data[key]);
            });
            xhr.send(formData);
        } else {
            xhr.send(data);
        }
    });
}

window.simpleAJAX = simpleAJAX;
